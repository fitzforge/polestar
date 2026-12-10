-- Retain a shortest-path frontier rooted at the goal's entrance connections.
-- Copyright (c) 2026 The Polestar authors. GPL-3.0-or-later.
local ns = select(2, ...)
local slice = ns.Path and ns.Path.Checkpoint
local GoalSearch = {}
ns.GoalSearch = GoalSearch

local huge, floor = math.huge, math.floor
local function nonnegative(x)
	return type(x) == "number" and x >= 0 and x < huge
end

-- One heap slot per discovered entrance. Decreasing a key never leaves an
-- obsolete entry to consume memory or a later frame's budget.
local function up(heap, label, i)
	while i > 1 do
		local j = floor(i / 2)
		local parent = heap[j]
		if parent.key <= label.key then break end
		heap[i], parent.pos, i = parent, i, j
	end
	heap[i], label.pos = label, i
end

local function pop(heap)
	local first, last = heap[1], heap[#heap]
	heap[#heap] = nil
	if #heap > 0 then
		local i = 1
		while i * 2 <= #heap do
			local j = i * 2
			if heap[j + 1] and heap[j + 1].key < heap[j].key then j = j + 1 end
			local child = heap[j]
			if last.key <= child.key then break end
			heap[i], child.pos, i = child, i, j
		end
		heap[i], last.pos = last, i
	end
	first.pos = nil
	return first
end

GoalSearch.HeapUpdate, GoalSearch.HeapPop = up, pop

local function offer(field, id, d, edgeCost, edgeYards, following)
	local label = field.labels[id]
	if label and (label.following ~= following or label.cost ~= edgeCost or label.yards ~= edgeYards) then
		-- The cheapest different first edge is enough to detect an equivalent
		-- onward route. Ties further along are checked at the following label.
		label.alternative = math.min(label.alternative or huge, math.max(d, label.distance))
	end
	if label and d >= label.distance then return label end
	if not label then
		if field.nodes >= field.limit then
			field.retired = "limit"
			return
		end
		label = {id = id}
		field.nodes = field.nodes + 1
		field.labels[id] = label
	elseif not label.pos then
		-- An improvement after settlement contradicts the supplied nonnegative graph.
		field.retired = "invalid"
		return
	end
	label.distance, label.key = d, d
	label.cost, label.yards, label.following = edgeCost, edgeYards, following
	up(field.heap, label, label.pos or #field.heap + 1)
	return label
end

function GoalSearch.New(target, targetYards, nodeLimit)
	local field = {labels = {}, heap = {}, nodes = 0, pops = 0, limit = nodeLimit}
	for id, cost in pairs(target) do
		if slice and field.nodes % 16 == 0 then slice() end
		local yards = targetYards[id]
		if not nonnegative(cost) or not nonnegative(yards) then
			field.retired = "invalid"
			break
		end
		if not offer(field, id, cost, cost, yards) then break end
	end
	return field
end

-- incoming(v, visit) enumerates EXACT forward arcs u -> v and calls
-- visit(u, cost, yards). Returning false means the list was incomplete.
-- The caller owns the graph, cache key, endpoint selection, detour/ceiling
-- checks and materialization. A budget exit retains every finished expansion.
-- A cancelled coroutine may have yielded inside a predecessor list: a second
-- borrower retires that field, so neither query can publish a partial expansion.
function GoalSearch.Route(field, source, sourceYards, incoming, maxPops, checkpoint, uniqueTolerance)
	if field.busy then field.retired = "busy" end
	if field.retired then return nil, nil, nil, 0, field.retired end
	field.busy = true
	local pops, best, bestCost, minOffset, unresolved = 0, nil, huge, huge, 0
	local function consider(label, access)
		local d = access + label.distance
		if d < bestCost then best, bestCost = label, d end
	end
	-- Every unsettled source's suffix costs at least the smallest open reverse distance.
	local function bounds()
		minOffset, unresolved = huge, 0
		local scanned = 0
		for id, access in pairs(source) do
			if slice and scanned % 32 == 0 then slice() end
			scanned = scanned + 1
			local label = field.labels[id]
			if label then consider(label, access) end
			if not label or label.pos then
				minOffset = math.min(minOffset, access)
				unresolved = unresolved + 1
			end
		end
	end
	local scanned = 0
	for id, access in pairs(source) do
		if slice and scanned % 32 == 0 then slice() end
		scanned = scanned + 1
		if not nonnegative(access) or not nonnegative(sourceYards[id]) then
			field.retired = "invalid"
			break
		end
	end
	if not field.retired then bounds() end
	local current
	local function visit(id, edgeCost, edgeYards)
		if field.retired then return false end
		if not nonnegative(edgeCost) or not nonnegative(edgeYards) then
			field.retired = "invalid"
			return false
		end
		local label = offer(field, id, current.distance + edgeCost, edgeCost, edgeYards, current)
		if not label then return false end
		if source[id] then consider(label, source[id]) end
		return true
	end
	local heap = field.heap
	while not field.retired and heap[1] and
		((unresolved > 0 and (heap[1].key + minOffset < bestCost
			or uniqueTolerance and heap[1].key + minOffset <= bestCost + uniqueTolerance))
			or uniqueTolerance and best and heap[1].key <= best.key + uniqueTolerance) do
		if pops >= maxPops then
			field.busy = false
			return nil, nil, nil, pops, "budget"
		end
		current = pop(heap)
		field.pops, pops = field.pops + 1, pops + 1
		if checkpoint then checkpoint() end
		if not field.retired and incoming(current.id, visit) == false and not field.retired then
			field.retired = "invalid"
		end
		if source[current.id] and not field.retired then
			-- A settled source is no longer a competitor; this also permits
			-- an immediate answer when the last source is already certified.
			bounds()
		end
	end
	if field.retired or not best then
		field.busy = false
		return nil, nil, nil, pops, field.retired or "unreachable"
	end
	-- Sum the chosen forward edges in travelling order, just as run does:
	-- reversing a long floating-point sum can otherwise change its last bits.
	local ids, cost, yards = {}, source[best.id], sourceYards[best.id]
	while best do
		if slice and #ids % 32 == 0 then slice() end
		ids[#ids + 1] = best.id
		cost, yards = cost + best.cost, yards + best.yards
		best = best.following
	end
	field.busy = false
	if field.retired then return nil, nil, nil, pops, field.retired end
	return ids, cost, yards, pops, "ready"
end

-- Lower bound for every still-open or undiscovered entrance, and its own
-- exact suffix once settled. A tentative route also supplies an upper bound.
function GoalSearch.Bounds(field, id)
	if not field or field.retired or field.busy then return 0 end
	local label = field.labels[id]
	if label and not label.pos then return label.distance, label.distance end
	local top = field.heap[1]
	if not top then return huge end
	return top.key, label and label.distance
end

-- No second first edge can tie a settled suffix. A different successor w
-- of u within tolerance has d(w) <= d(u)+tolerance on this nonnegative graph.
function GoalSearch.UniqueLabel(field, label, tolerance)
	return label ~= nil and not label.pos
		and (not label.alternative or label.alternative > label.distance + tolerance)
		and (not field.heap[1] or field.heap[1].key > label.key + tolerance)
end

-- A route with no equal-cost alternative, for callers whose walking proof
-- depends on the exact sequence of hops. Complete the equal-distance part
-- of the frontier separately when a provisional answer cannot prove this.
function GoalSearch.Unique(field, source, sourceYards, route, cost, tolerance)
	if not field or field.busy or field.retired or not route or not route[1] then return false end
	local snapshot, scanned = field.pops, 0
	for id, access in pairs(source) do
		if slice and scanned % 32 == 0 then slice() end
		scanned = scanned + 1
		if id ~= route[1] and access + GoalSearch.Bounds(field, id) <= cost + tolerance then return false end
	end
	for i, id in ipairs(route) do
		if slice and i % 16 == 1 then slice() end
		local label = field.labels[id]
		if not GoalSearch.UniqueLabel(field,label,tolerance) or (label.following and label.following.id) ~= route[i+1] then return false end
	end
	return not field.retired and not field.busy and field.pops == snapshot
end
