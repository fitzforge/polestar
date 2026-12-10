-- Run each route through the real forward and goal-aware routers. Origins for
-- the two re-asks come from the forward walk, so both modes see identical asks.
local routes = ...
local P, D = Polestar_NavEngine, Polestar.Nav.danger
local queue = {}
P.after = function(f) queue[#queue+1] = f end
P.budget = math.huge
local function ask(q, from, to, checked, owner)
	local danger = D.Table(q.level, P.ZoneAt(q.map,from.x,from.y), P.ZoneAt(q.map,to.x,to.y))
	if q.danger then
		local prices = {}
		for zone, price in pairs(danger or {}) do prices[zone] = price end
		for zone, price in pairs(q.danger) do prices[zone] = price > 1 and price or nil end
		danger = prices
	end
	local options = {profile=q.profile or (checked and "Alliance" or nil),style="balanced",
		danger=danger,walkLevel=checked and (q.level or 60) or nil,goalSearch=owner}
	local result
	P.Find(q.map,from,to,function(line,cost,job)
		assert(cost ~= "error", q.id)
		result = {line=line, cost=cost, yards=job.yards, hit=job.goalHit}
	end,options)
	while #queue > 0 do table.remove(queue,1)() end
	return assert(result,q.id .. ": missing callback")
end
local function point(a) return {x=a[1],y=a[2],z=a[3]} end
local function close(a,b)
	return a == b or (type(a)=="number" and type(b)=="number" and math.abs(a-b) <= math.max(1e-7,1e-10*math.abs(a)))
end
local function same(a,b,where)
	assert(close(a.cost,b.cost) and close(a.yards,b.yards), where .. ": cost, yards or refusal changed")
	local x,y = a.line,b.line
	assert((not x and not y) or (x and y and #x==#y), where .. ": path changed")
	for i,p in ipairs(x or {}) do
		local v=y[i]
		assert(p.x==v.x and p.y==v.y and p.z==v.z and (p.rideFrom~=nil)==(v.rideFrom~=nil) and (p.rideFrom==x[i-1])==(v.rideFrom==y[i-1]), where .. ": vertex " .. i)
	end
end
local queries, found, hits = 0,0,0
for _,q in ipairs(routes) do
	local from,to=point(q.from),point(q.to)
	P.ClearCaches()
	local walk=ask(q,from,to,false).line
	local starts={from}
	if walk and #walk>=3 then
		local seen={}
		for _,fraction in ipairs({.18,.55}) do
			local f=fraction*(#walk-1)
			-- Round ties to even, as in the original corpus replay.
			local index=math.floor(f+.5)
			if f==index-.5 and index%2==1 then index=index-1 end
			local p=walk[1+math.max(1,math.min(#walk-2,index))]
			local function at(v) return p.x==v.x and p.y==v.y and p.z==v.z end
			if not at(from) and not at(to) and not seen[p] then
				starts[#starts+1]={x=p.x,y=p.y,z=p.z}
				seen[p]=true
			end
		end
	end
	for _,checked in ipairs({false,true}) do
		local controls={}
		P.ClearCaches()
		for i,s in ipairs(starts) do controls[i]=ask(q,s,to,checked) end
		P.ClearCaches()
		local owner={}
		for i,s in ipairs(starts) do
			local r=ask(q,s,to,checked,owner)
			same(controls[i],r,q.id .. " (origin " .. i .. ", checked " .. tostring(checked) .. ")")
			queries=queries+1
			if r.line then found=found+1 end
			if r.hit then hits=hits+1 end
		end
	end
end
emit({queries=queries, found=found, hits=hits})
