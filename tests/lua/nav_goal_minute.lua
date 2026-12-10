-- Elwynn, world yards. Twelve straight legs of a surveyed minute fleeing
-- Goldshire. Surface heights and traversability come from the shipped map.
local radius, reuse = ...
local N, P, nav = Polestar.Nav, Polestar_NavEngine, stub.nav
local gx, gy, gz = -9978, 214, 30.456078186035
local frame = 1/60
nav.useGameGround()
local profiling = os.getenv("POLESTAR_GOAL_PROFILE")=="1"
if profiling and os.getenv("POLESTAR_GOAL_BUDGET") then
	local cap = tonumber(os.getenv("POLESTAR_GOAL_BUDGET"))
	assert(cap and cap>=P.sliceMin and cap<math.huge, "budget must be finite and at least Path.sliceMin")
	P.budget,P.rushBudget,P.calmBudget,P.burstBudget,P.sliceMax = cap,cap,cap,cap,cap
end

local function place(p)
	nav.place(p.x,p.y)
	nav.player.z = p.z
end

local function distance(p)
	return math.sqrt((p.x-gx)^2+(p.y-gy)^2)
end

-- Nearest connected deck. Prefetching is allowed only while preparing the
-- independent trace, before clearing the router cache and starting the walk.
local function stride(prev, x, y, prepare)
	local floors = {}
	local n = P.SurfacesAt(0,x,y,floors)
	if prepare then
		for i=1,240 do
			if n then break end
			stub.advance(frame,frame)
			n = P.SurfacesAt(0,x,y,floors)
		end
	end
	if prepare and n and n>0 and P.Sight(0,prev.x,prev.y,prev.z,x,y,nil,"Alliance",true)==nil then
		-- At a tile boundary the idle surface reader can retain just the new
		-- tile. A short reference walk loads both before checking the stride.
		local finished=false
		P.Find(0,prev,{x=x,y=y,z=floors[1]},function() finished=true end,{profile="Alliance"})
		for i=1,240 do
			if finished then break end
			stub.advance(frame,frame)
		end
	end
	local best
	for i=1,n or 0 do
		local z = floors[i]
		if math.abs(z-prev.z)<4 and (not best or math.abs(z-prev.z)<math.abs(best-prev.z))
			and P.Sight(0,prev.x,prev.y,prev.z,x,y,z,"Alliance",true) then best=z end
	end
	assert(best, ("disconnected player stride %.9f %.9f %.3f => %.9f %.9f (%s decks)"):format(prev.x,prev.y,prev.z,x,y,tostring(n)))
	return {x=x,y=y,z=best}
end

local start = radius==0 and {x=-9434,y=22,z=58} or {x=-9554,y=78,z=59}
local trace,yards = {},0
if radius==0 then
	local legs = {
		{108,1,0},{36,0,-1},{252,1,0},{108,0,-1},{1764,1,0},{204,1,1},
		{828,1,0},{72,0,-1},{72,1,0},{36,0,-1},{36,1,0},{84,0,-1},
	}
	local prev = start
	for _,leg in ipairs(legs) do
		local count,dx,dy = unpack(leg)
		-- One 25/6 yd cell in 36 frames, one diagonal in 51; both at most 7 yd/s.
		local step = (25/6)/(dx~=0 and dy~=0 and 51 or 36)
		for j=1,count do
			local p = stride(prev,prev.x+dx*step,prev.y+dy*step,true)
			assert(distance(p)>distance(prev))
			yards=yards+math.sqrt((p.x-prev.x)^2+(p.y-prev.y)^2)
			trace[#trace+1],prev=p,p
		end
	end
	assert(#trace==3600)
	P.ClearCaches()
end

-- Attribute actual CPU only while each full search coroutine runs. The scheduler
-- reads a separate deterministic clock, so host load cannot move the player.
local elapsed, resume = {}, coroutine.resume
coroutine.resume = function(thread, job, ...)
	if type(job) ~= "table" or elapsed[job] == nil then return resume(thread, job, ...) end
	local began = os.clock()
	local ok, points, cost = resume(thread, job, ...)
	elapsed[job] = elapsed[job] + (os.clock() - began) * 1000
	return ok, points, cost
end

local asks,initial = {},nil
local moving = false
local find = P.Find
P.Find = function(map,from,to,callback,opts)
	local o = {}
	for k,v in pairs(opts) do o[k]=v end
	if not reuse then o.goalSearch=nil end
	local r = {}
	if moving then asks[#asks+1]=r end
	local handle = find(map,from,to,function(line,cost,job)
		assert(line,tostring(cost))
		if not initial then initial=line end
		r.expansions,r.warm,r.hit = job.expansions,job.goalWarm,job.goalHit
		r.cpuMs,r.slices = elapsed[job],job.frames
		callback(line,cost,job)
	end,o)
	elapsed[handle] = 0
	return handle
end
place(start)
local map,mx,my = nav.mapPoint(gx,gy)
N.SetTarget(map,mx,my,"Elwynn goal",nil,nil,gz)
local worstFrame = 0
local function sample()
	local began = os.clock()
	stub.advance(frame,frame)
	N.Sample()
	if moving then worstFrame=math.max(worstFrame,(os.clock()-began)*1000) end
end
for i=1,1200 do
	sample()
	if i>=240 and initial then break end
end
assert(initial,"initial measured walk missing")
moving=true
nav.speed=7
if radius==0 then
	for _,p in ipairs(trace) do place(p);sample() end
	moving=false
	for i=1,300 do sample() end
	for _,r in ipairs(asks) do assert(r.expansions and r.expansions>0,"unfinished re-ask") end
	emit({frames=#trace,yards=yards,asks=asks,worstFrameMs=worstFrame,startDistance=distance(start),endDistance=distance(trace[#trace])})
else
	local nextPoint = initial[2]
	local dx,dy = nextPoint.x-start.x,nextPoint.y-start.y
	local len = math.sqrt(dx*dx+dy*dy)
	local p = start
	for i=1,math.ceil(radius/(7*frame)) do
		local offset = math.min(radius,i*7*frame)
		p = stride(p,start.x+offset*dy/len,start.y-offset*dx/len)
		place(p);sample()
	end
	local state,_,_,nx,ny,measured=N.Sample()
	assert(state=="travel" and measured and N.walk.SightAim())
	local x,y=p.x+nx,p.y+ny
	local along,off=N.walk.Progress(0,gx,gy)
	local gap,aimAlong,prior=math.huge,0,0
	for i=2,#initial do
		local a,b=initial[i-1],initial[i]
		local vx,vy=b.x-a.x,b.y-a.y
		local length=math.sqrt(vx*vx+vy*vy)
		if length>0 then
			local t=math.max(0,math.min(1,((x-a.x)*vx+(y-a.y)*vy)/(length*length)))
			local dist=math.sqrt((x-a.x-t*vx)^2+(y-a.y-t*vy)^2)
			if dist<gap then gap,aimAlong=dist,prior+t*length end
			prior=prior+length
		end
	end
	local visible=P.Sight(0,p.x,p.y,p.z,x,y,nil,"Alliance",true)
	nav.speed=0
	for i=1,600 do sample() end
	emit({offset=off,along=along,aimAlong=aimAlong,gap=gap,visible=visible,askCount=#asks})
end
