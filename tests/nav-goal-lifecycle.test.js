'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon, ROOT } = require('./helpers/lua');
const { navFiles } = require('../tools/lib/nav/eval/run');
const { routes } = require('../tools/lib/nav/eval/routes.json');
const nav = navFiles(path.join(ROOT, 'addon/Polestar_Nav'));

function point([x,y,z]) { return `{x=${x},y=${y},z=${z}}`; }
const kh = routes.find(r => r.id === 'kharanos-thelsamar');
const tn = routes.find(r => r.id === 'barrens-taurajo-northwatch');
const gs = routes.find(r => r.id === 'goldshire-sw-tradedistrict');
function exercise(script) {
	const { emitted } = runAddon({stubs:['stub_encoding.lua'],addons:[{name:'Polestar_Nav',files:nav}],script:`
local P=Polestar_NavEngine
local queue,clock={},0
P.after=function(f) queue[#queue+1]=f end
P.clock=function() clock=clock+.12;return clock end
local function step()
	if #queue==0 then return false end
	table.remove(queue,1)();return true
end
local function drain() while step() do end end
local function ask(map,from,to,opts)
	local result={}
	local handle=P.Find(map,from,to,function(line,cost,j)
		result.n=(result.n or 0)+1
		result.line,result.cost,result.job=line,cost,j
	end,opts)
	return handle,result
end
${script}`});
	return emitted[0];
}

test('cancelling a paused goal search drops its partially expanded frontier and queued callback', () => {
	const got=exercise(`
local owner={}
local _,warm=ask(0,${point(kh.from)},${point(kh.to)},{goalSearch=owner});drain()
local job,old=ask(0,{x=-5781.25,y=-1072.91666666667,z=386},${point(kh.to)},{goalSearch=owner})
while not (owner.field and owner.field.busy) do assert(step(),"goal field never became active") end
local field=owner.field
local pops=field.pops
P.Pause(job);drain()
local unchanged=not old.n and pops==field.pops
P.Resume(job)
assert(step())
P.Cancel(job)
local abandoned=owner.field==field and field.busy
local _,nextGoal=ask(1,${point(tn.from)},${point(tn.to)},{goalSearch=owner,profile="Horde",style="roads"})
drain()
local replacement=owner.field~=field
P.ClearCaches()
local _,control=ask(1,${point(tn.from)},${point(tn.to)},{profile="Horde",style="roads"})
drain()
emit({unchanged=unchanged,abandoned=not not abandoned,stale=old.n or 0,
	nextCount=nextGoal.n,replacement=replacement,cost=nextGoal.cost,expected=control.cost,
	points=#nextGoal.line,expectedPoints=#control.line})
`);
	assert.equal(got.unchanged,true);
	assert.equal(got.stale,0);
	assert.equal(got.abandoned,false);
	assert.equal(got.replacement,true);
	assert.equal(got.nextCount,1);
	assert.equal(got.cost,got.expected);
	assert.equal(got.points,got.expectedPoints);
});

test('a refused checked walk publishes neither a goal hit nor an origin hint', () => {
	const got=exercise(`
Polestar={Nav={danger={}}}
assert(loadfile("addon/Polestar/Nav/GroundSafety.lua"))("Polestar",Polestar)
local owner,goal={},${point(gs.to)}
local opts={goalSearch=owner,profile="Alliance",style="balanced",walkLevel=60}
local _,initial=ask(0,${point(gs.from)},goal,opts);drain()
local original=owner.origin
local _,later=ask(0,{x=-9452.08333333334,y=52.0833333333339,z=58},goal,opts);drain()
emit({refused=later.line==nil,reason=later.cost,hit=not not later.job.goalHit,
	published=owner.origin~=nil and owner.origin~=original})
`);
	assert.equal(got.refused,true);
	assert.equal(got.reason,'no safe walking route');
	assert.equal(got.hit,false);
	assert.equal(got.published,false);
});

test('the arrow replaces the pending goal owner on retarget and releases it on clear', () => {
	const {emitted:[got]}=runAddon({
		stubs:['stub_nav.lua','stub_encoding.lua'],
		addons:[{name:'Polestar_Nav',files:nav},{name:'Polestar',files:['Core/Init.lua','Nav/Nav.xml']}],
		before:`
local n=stub.nav
local b=n.maps[9000]
b.left,b.right,b.top,b.bottom=1535.417,-1935.417,-7939.583,-10254.166
n.level,n.faction=60,"Alliance"
n.Compat.GetPlayerUnitPosition=function() local p=n.player;return p.wx,p.wy,p.z,p.c end
n.place(-9462.7,16.2);n.player.z=57`,
		login:true,
		script:`
local N,P=Polestar.Nav,Polestar_NavEngine
local frames, handles={},{}
stub.nav.useGameGround()
P.after=function(f) frames[#frames+1]=f end
local find=P.Find
P.Find=function(m,s,t,cb,o)
	local r={owner=o and o.goalSearch}
	local job=find(m,s,t,function(...) r.callback=true; return cb(...) end,o)
	r.handle=job
	handles[#handles+1]=r
	return job
end
local function set(x,y,z)
	local m,a,b=stub.nav.mapPoint(x,y)
	N.SetTarget(m,a,b,"walk",nil,nil,z)
	N.Sample()
end
set(-9791.249,164.438,27.373)
local a=N.walk.goalSearch
local first=handles[#handles]
set(-9978,214,30.456)
local b=N.walk.goalSearch
local second=handles[#handles]
N.ClearTarget()
local state=N.Sample()
while #frames>0 do table.remove(frames,1)() end
emit({owners=a and b and a~=b and first.owner==a and second.owner==b or false,
	cleared=N.walk.goalSearch==nil,state=state,
	cancelled=first.handle.cancelled and second.handle.cancelled or false,
	stale=first.callback or second.callback or false})`});
	assert.deepEqual(got,{owners:true,cleared:true,state:'none',cancelled:true,stale:false});
});

test('changed faction, style, danger prices and goal height replace the destination field', () => {
	const got=exercise(`
local owner,to={},${point(kh.to)}
local from=${point(kh.from)}
local previousField,previousKey
local rows,controls={},{}
local near={x=-5781.25,y=-1072.91666666667,z=386}
local changes={
	{profile="Alliance",style="balanced",height=to.z},
	{profile="Horde",style="balanced",height=to.z},
	{profile="Horde",style="roads",height=to.z},
	{profile="Horde",style="roads",danger={[1426]=3},height=to.z},
	{profile="Horde",style="roads",danger={[1426]=3},height=to.z+.5}
}
for run=1,2 do
	P.ClearCaches()
	for i,change in ipairs(changes) do
		local target={x=to.x,y=to.y,z=change.height}
		local opts={profile=change.profile,style=change.style,danger=change.danger,goalSearch=run==2 and owner or nil}
		-- The ordinary path cache keys on snapped floors. Use a fresh pair of
		-- origins for the half-yard height change so the goal field is consulted.
		local first=i==5 and {x=-5618.75,y=-1439.58333333333,z=398} or from
		local nextStart=i==5 and {x=-5564.58333333333,y=-1564.58333333333,z=398} or near
		local _,seed=ask(0,first,target,opts);drain()
		local _,r=ask(0,nextStart,target,opts);drain()
		if run==1 then
			controls[i]=r
		else
			rows[i]={fresh=owner.key~=previousKey and owner.field~=previousField,
				equal=controls[i].cost==r.cost and stub.json(controls[i].line)==stub.json(r.line)}
			previousKey,previousField=owner.key,owner.field
		end
	end
end
emit(rows)`);
	assert.equal(got.length,5);
	for(const [i,row] of got.entries()) assert.deepEqual(row,{fresh:true,equal:true},`price or goal change ${i+1}`);
});

test('exhausting a job budget while the reverse frontier is suspended releases the field', () => {
	const got = exercise(`
local owner = {}
local goal = ${point(kh.to)}
local options = {goalSearch=owner}
local _, first = ask(0, ${point(kh.from)}, goal, options); drain()
local job, limited = ask(0, {x=-5781.25,y=-1072.91666666667,z=386}, goal, options)
while not (owner.field and owner.field.busy) do assert(step(), "frontier never became active") end
local partial, previousBudget = owner.field, P.jobBudget
P.jobBudget = 0
drain()
P.jobBudget = previousBudget
local abandoned = owner.field==partial and partial.busy
local _, later = ask(0, {x=-5622.91666666667,y=-2222.91666666667,z=424}, goal, options); drain()
emit({reason=job.reason,answer=limited.cost,count=limited.n,abandoned=not not abandoned,
	priced=type(later.cost)=="number",again=later.n})`);
	assert.deepEqual(got, {reason:'budget',answer:'budget',count:1,abandoned:false,priced:true,again:1});
});

test('resetting map data prices the source tile again for identical world coordinates', () => {
	const route = routes.find(r => r.id === 'goldshire-fargodeep');
	const got = exercise(`
local owner, floors, epochs = {}, {}, {}
local options = {goalSearch=owner}
local goal, near = ${point(route.to)}, {x=-9464.58333333334,y=77.0833333333339,z=58}
for run=1,2 do
	P.ClearCaches()
	local _, first = ask(0, ${point(route.from)}, goal, options); drain()
	local _, next = ask(0, near, goal, options); drain()
	floors[run], epochs[run] = owner.tileFloor, owner.data
end
emit({created=floors[1]~=nil and floors[2]~=nil,renewed=floors[1]~=floors[2],map=epochs[1]~=epochs[2]})`);
	assert.deepEqual(got, {created:true,renewed:true,map:true});
});

test('changing the allowed reach of an otherwise identical goal drops the old field before searching', () => {
	const got = exercise(`
local owner, goal = {}, ${point(kh.to)}
local opts = {goalSearch=owner}
local from = ${point(kh.from)}
ask(0,from,goal,opts);drain()
ask(0,{x=-5781.25,y=-1072.91666666667,z=386},goal,opts);drain()
assert(owner.field)
goal.reach = 10
local job = ask(0,from,goal,opts)
emit({cleared=owner.field==nil,reach=owner.reach})
P.Cancel(job)`);
	assert.deepEqual(got, {cleared:true,reach:10});
});

test('building a large initial goal frontier yields within each half-millisecond slice and can be cancelled', () => {
	const got = exercise(`
local ns={Path=P}
assert(loadfile("addon/Polestar_Nav/Routing/GoalSearch.lua"))("Polestar_Nav",ns)
P.budget,P.rushBudget,P.calmBudget=.5,.5,.5
local now, visited, worst=0,0,0
P.clock=function() return now end
local goal={}
for i=1,500 do goal[i]=1 end
-- Charge six microseconds for each distinct connector visited. A whole table
-- scan takes 3 ms, six times the slice. The hardware clock plays no part.
local yards=setmetatable({}, {__index=function()
	now=now+.006
	visited=visited+1
	return 1
end})
local function frame()
	local before=now
	local ran=step()
	worst=math.max(worst,now-before)
	now=before+1000/60
	return ran
end
local function start()
	visited=0
	local result={}
	local point={x=-9434,y=22,z=58}
	local job=P.Find(0,point,point,function() result.answered=true end,{goalSearch={}})
	-- Isolate this stage of the actual job so every charged step is known.
	job.co=coroutine.create(function()
		result.field=ns.GoalSearch.New(goal,yards,500)
		return {point},0
	end)
	return job,result
end
local job, cancelled=start()
while visited==0 do assert(frame()) end
assert(visited<500, "seed loop overran the first slice")
local pausedAt=visited
P.Cancel(job)
while frame() do end
assert(visited==pausedAt and not cancelled.field and not cancelled.answered)
local _, finished=start()
local active=0
while true do
	local before=visited
	if not frame() then break end
	if visited>before then active=active+1 end
end
assert(finished.answered)
emit({visits=visited,nodes=finished.field.nodes,active=active,worst=worst})`);
	assert.equal(got.visits, 500);
	assert.equal(got.nodes, 500);
	assert.ok(got.active >= 6, 'frontier construction spans multiple slices');
	assert.ok(got.worst <= 0.500001, `longest slice took ${got.worst} ms`);
});
