-- Enemy ground refuses no walk (0.4.2.1, Fitz: "go back to our original danger pathing"). As before 0.4.2 the
-- router prices the other faction's towns (Costs, hostile hubs) and the arrow walks into one when it has to,
-- saying so ("Hostile town: <names>", Travel.HubText); 0.4.2's veto here sent players straight at quest goals
-- in Hillsbrad Fields and Shen'dar Village with "No safe walking route", and round a portal for a walk of 150 yd.
-- The towns and guard posts (DangerAreas/DangerHubs: ownership cells kept where builds 70532 and 70959 share the
-- terrain, guard disks from 70532) still keep the arrow's bearing from easing across their edge.
local _,ns=...
local D=ns.Nav.danger
local floor,abs,min,max,byte,sub,concat,rawget,type,pairs,setmetatable=math.floor,math.abs,math.min,math.max,string.byte,string.sub,table.concat,rawget,type,pairs,setmetatable
local REVIEWED=70959 -- the newest build the ground data was paired against (the data files' first line)
local _,build=GetBuildInfo()
if not (tonumber(build) and tonumber(build)<=REVIEWED) then
 ns.Log('ground: client build '..tostring(build)..' is newer than the enemy-town data (70532, 70959); the arrow still eases by it')
end
local pad=.55+1e-7 -- include a shoulder exactly on either edge despite world-to-cell rounding
local DIV4={[0]=1,4,16,64}
local function hitDisk(disks,o,radii,x,y,dx,dy,dd,half)
 -- Two biased 24-bit coordinates in tenths of a yard, then the padded radius-squared index.
 local a,b,c,d,e,f,k=byte(disks,o,o+6)
 local u,v=((a*256+b)*256+c-8388608)/10-x,((d*256+e)*256+f-8388608)/10-y
 if half then -- Distance to the square around a stationary centre.
  u,v=max(0,abs(u)-half),max(0,abs(v)-half)
 else
  local t=dd>0 and min(1,max(0,(u*dx+v*dy)/dd)) or 0
  u,v=u-t*dx,v-t*dy
 end
 return u*u+v*v<=radii[k]
end
local function intersects(disks,radii,x,y,dx,dy,dd,half)
 if not disks then return false end
 for i=1,#disks,7 do
  if hitDisk(disks,i,radii,x,y,dx,dy,dd,half) then return true end
 end
 return false
end
local function findBin(idx,key)
 local n=floor(#idx/5)-1
 if n<1 then return nil end
 local target,lo,hi=key+8388608,0,n-1
 while lo<=hi do
  local mid=floor((lo+hi)/2)
  local p=mid*5+1
  local a,b,c=byte(idx,p,p+2)
  local k=(a*256+b)*256+c
  if k==target then
   local s1,s2=byte(idx,p+3,p+4)
   local e1,e2=byte(idx,p+8,p+9)
   return s1*256+s2,e1*256+e2
  elseif k<target then lo=mid+1 else hi=mid-1 end
 end
 return nil
end
local function intersectsPacked(bins,key,radii,x,y,dx,dy,dd,half)
 local idx=rawget(bins,'idx')
 if not idx then return false end
 local s,e=findBin(idx,key)
 if not s then return false end
 local refs,disks=rawget(bins,'refs'),rawget(bins,'disks')
 for j=s,e-1 do
  local r1,r2=byte(refs,j*2+1,j*2+2)
  if hitDisk(disks,(r1*256+r2)*7+1,radii,x,y,dx,dy,dd,half) then return true end
 end
 return false
end
local hubMT={__index=function(bins,key)
 if type(key)~='number' then return nil end
 local idx=rawget(bins,'idx')
 if not idx then return nil end
 local s,e=findBin(idx,key)
 if not s then return nil end
 local refs,disks,out=rawget(bins,'refs'),rawget(bins,'disks'),{}
 for j=s,e-1 do
  local r1,r2=byte(refs,j*2+1,j*2+2)
  local o=(r1*256+r2)*7+1
  out[#out+1]=sub(disks,o,o+6)
 end
 return concat(out)
end}
if D.hubBins then
 for _,f in pairs(D.hubBins) do
  for _,bins in pairs(f) do
   if rawget(bins,'idx') then setmetatable(bins,hubMT) end
  end
 end
end
-- The bounds cover a square around (x,y); zero dx,dy makes the ownership-cell bounds sufficient.
local function touches(cells,bins,radii,enemy,x,y,dx,dy,dd,lo,hi,le,ri,half)
 for r=floor(lo/128),floor(hi/128) do for c=floor(le/128),floor(ri/128) do
  local k=r*512+c
  if intersects(rawget(bins,k),radii,x,y,dx,dy,dd,half) or intersectsPacked(bins,k,radii,x,y,dx,dy,dd,half) then return true end
 end end
 local pages=D.areaPages
 for r=floor(512-(hi+pad)*.03),floor(512-(lo-pad)*.03) do for c=floor(512-(ri+pad)*.03),floor(512-(le-pad)*.03) do
  local v=cells[floor(r/16)*64+floor(c/16)]
  if v then
   if type(v)=='string' then
    v=floor(byte(v,(r%16)*16+c%16+1)/64)
   elseif v<0 then
    local idx=(r%16)*16+c%16
    local b=pages and byte(pages,(-v-1)*64+floor(idx/4)+1) or 0
    v=floor(b/DIV4[idx%4])%4
   else
    v=floor(v/64)
   end
   if v==enemy then
    -- A diagonal can miss an occupied corner even though its bounds overlap.
    local cx,cy=(511.5-r)/.03,(511.5-c)/.03
    if abs((cx-x)*dy-(cy-y)*dx)<=(.5/.03+pad)*(abs(dx)+abs(dy)) then return true end
   end
  end
 end end
 return false
end

-- The walking engine's strict searches (Polestar_Nav's Path.lua, Safe) ask this of every segment they keep:
-- nil, nothing on the ground vetoes a walk.
function D.Blocked() return nil end

-- Next to enemy ground show the checked bearing instead of easing through unchecked intermediate headings.
-- Cache one 4-yard square; another 2 yards on each side covers the next strides. False on a map or for a
-- character without the data.
local lastCells,lastBins,lastX,lastY,lastNear
function D.NearEnemyGround(map,x,y,profile)
 local cells,bins=D.areaCells and D.areaCells[map],D.hubBins and D.hubBins[map] and D.hubBins[map][profile]
 if not (cells and bins and D.hubRadii and (profile=='Alliance' or profile=='Horde')) then return false end
 local i,j=floor(x/4),floor(y/4)
 if lastCells~=cells or lastBins~=bins or lastX~=i or lastY~=j then
  local cx,cy=i*4+2,j*4+2
  lastNear=touches(cells,bins,D.hubRadii,profile=='Alliance' and 2 or 1,cx,cy,0,0,0,cx-4,cx+4,cy-4,cy+4,4)
  lastCells,lastBins,lastX,lastY=cells,bins,i,j
 end
 return lastNear
end
