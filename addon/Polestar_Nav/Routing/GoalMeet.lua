-- Connect a fresh source to the settled part of a retained destination search.
-- Copyright (c) 2026 The Polestar authors. GPL-3.0-or-later.
local ns = select(2, ...)
local slice = ns.Path and ns.Path.Checkpoint
local GoalMeet = {}
ns.GoalMeet = GoalMeet
local huge = math.huge
local function valid(n) return type(n) == "number" and n >= 0 and n < huge end

-- Forward paths end on their FIRST settled reverse label. This partitions the
-- possible walks, so meeting the same suffix twice cannot invent a tie. A walk
-- that reaches a virtual goal edge before entering the field competes as well.
function GoalMeet.Route(field, source, sourceYards, outgoing, forwardH, maxPops, checkpoint, tolerance, target, targetYards, ceiling, wantCandidate)
	local search = ns.GoalSearch
	if not field or field.retired or field.busy or not target or not targetYards or maxPops <= 0 then return nil, nil, nil, 0 end
	tolerance = tolerance or 0
	if not valid(tolerance) then return nil, nil, nil, 0 end
	local horizon = valid(ceiling) and ceiling or huge
	local snapshot = field.pops
	local heap, labels, count, pops = {}, {}, 0, 0
	local capacity = math.min(2048, 4 * maxPops)
	local chosen, suffix, best, second = nil, nil, huge, huge
	local hintTail, hintPrefix, tailPrice, prefixPriority = nil, nil, huge, huge
	local failed = false
	local function miss()
		-- A caller may measure this entrance before trying again. Its identity
		-- alone carries no shortest-path, uniqueness or forward-order proof.
		local first = wantCandidate and (chosen or hintTail or hintPrefix)
		while first and first.parent do
			if slice then slice() end
			first = first.parent
		end
		return nil, nil, nil, pops, first and first.id or nil
	end
	local function offer(id, distance, parent, edge, yards)
		if not valid(distance) or not valid(edge) or not valid(yards) then failed = true; return false end
		local label = labels[id]
		if not label then
			-- A settled vertex has an exact suffix. For any other vertex the
			-- cheapest entry on the reverse frontier lower-bounds its suffix.
			local lower = search.Bounds(field,id)
			if distance + lower > horizon + tolerance or lower == huge then return true end
			if count >= capacity then failed = true; return false end
			label = {id=id, lower=lower}
			labels[id], count = label, count + 1
		elseif label.parent ~= parent or label.edge ~= edge or label.yards ~= yards then
			label.other = math.min(label.other or huge, math.max(label.distance, distance))
		end
		if label.distance and distance >= label.distance then return true end
		-- Falling back on a late improvement makes admissibility sufficient,
		-- independent of any consistency assumptions about the queue key.
		if label.distance and not label.pos then failed = true; return false end
		label.distance, label.parent, label.edge, label.yards = distance, parent, edge, yards
		label.key = distance + label.lower
		search.HeapUpdate(heap, label, label.pos or #heap + 1)
		return true
	end
	-- A moved start can seed hundreds of crossings before the first pop.
	local seeded = 0
	for id, access in pairs(source) do
		if slice and seeded % 16 == 0 then slice() end
		seeded = seeded + 1
		if not offer(id,access,nil,access,sourceYards[id]) then return miss() end
	end
	local function candidate(item, tail, cost)
		if cost > horizon + tolerance then return end
		if cost < best then
			second, chosen, suffix, best = best, item, tail, cost
			horizon = math.min(horizon, best)
		else
			second = math.min(second, cost)
		end
	end
	local current
	local function visit(id, edge, yards)
		if not valid(edge) then failed = true; return false end
		return offer(id,current.distance + edge,current,edge,yards)
	end
	while heap[1] and heap[1].key <= horizon + tolerance do
		if pops >= maxPops then return miss() end
		current = search.HeapPop(heap)
		pops = pops + 1
		if checkpoint then checkpoint() end
		if field.busy or field.retired or field.pops ~= snapshot then return miss() end
		local tail = field.labels[current.id]
		if wantCandidate then
			-- A tentative reverse label supplies a complete but unverified walk.
			-- Otherwise nominate the most promising popped prefix; the native
			-- heuristic ranks a measurement only and may overprice a packed arc.
			if tail and current.distance + tail.distance < tailPrice then
				hintTail, tailPrice = current, current.distance + tail.distance
			elseif not hintTail then
				local estimate = forwardH(current.id)
				if valid(estimate) and current.distance + estimate < prefixPriority then
					hintPrefix, prefixPriority = current, current.distance + estimate
				end
			end
		end
		if tail and not tail.pos then
			candidate(current, tail, current.distance + tail.distance)
		else
			local finish = target[current.id]
			if finish then
				if not valid(finish) or not valid(targetYards[current.id]) then return miss() end
				candidate(current, nil, current.distance + finish)
			end
			if outgoing(current.id, visit) == false or failed then return miss() end
		end
	end
	if not chosen or best > horizon or second <= best + tolerance or field.busy or field.retired or field.pops ~= snapshot then return miss() end
	-- The search processed every prefix capable of tying this goal, including
	-- zero-cost arcs after settlement. Inspect all alternative arrivals on the
	-- actual prefix and all alternative departures on the retained suffix.
	local backwards, node = {}, chosen
	while node do
		if slice and #backwards % 32 == 0 then slice() end
		if node.other and node.other <= node.distance + tolerance then return miss() end
		backwards[#backwards + 1], node = node, node.parent
	end
	local ids, proof = {}, {}
	local first = backwards[#backwards]
	local cost, yards = first.edge, first.yards
	for i = #backwards, 1, -1 do
		if slice and i % 32 == 0 then slice() end
		node = backwards[i]
		ids[#ids + 1] = node.id
		local nextNode = backwards[i-1]
		if nextNode then
			proof[node.id] = {following=nextNode,cost=nextNode.edge}
			cost, yards = cost + nextNode.edge, yards + nextNode.yards
		end
	end
	if suffix then
		while suffix do
			if slice and #ids % 32 == 0 then slice() end
			if not search.UniqueLabel(field, suffix, tolerance) then return miss() end
			proof[suffix.id] = suffix
			cost, yards = cost + suffix.cost, yards + suffix.yards
			suffix = suffix.following
			if suffix then ids[#ids + 1] = suffix.id end
		end
	else
		local finish = target[chosen.id]
		proof[chosen.id] = {cost=finish}
		cost, yards = cost + finish, yards + targetYards[chosen.id]
	end
	if not ns.GoalProof.Compatible(ids, {labels=proof}, forwardH, first.edge)
		or field.busy or field.retired or field.pops ~= snapshot then return miss() end
	return ids, cost, yards, pops, wantCandidate and first.id or nil
end

-- Lower bound on *any* continuation from the listed entrances of one tile.
-- All enter for free, so it remains valid whichever entrance the real player
-- can reach. The pending minimum bounds every unfinished path; on a partially
-- enumerated row its own priority still participates in that minimum.
function GoalMeet.Lower(field, sources, outgoing, target, maxPops, checkpoint)
	if not field or field.retired or field.busy or not target or not sources[1] then return 0, 0 end
	local search, snapshot = ns.GoalSearch, field.pops
	local labels, heap = {}, {}
	local best, count, pops = huge, 0, 0
	local capacity = math.min(2048, math.max(#sources, 4 * maxPops))
	local full, invalid = false, false
	local function offer(id, distance)
		local label = labels[id]
		if label and distance >= label.distance then return true end
		if not label then
			local lower = search.Bounds(field, id)
			if lower == huge or distance + lower >= best then return true end
			if count >= capacity then full = true; return false end
			count = count + 1
			label = {id=id, lower=lower}
			labels[id] = label
		end
		-- A decrease after settlement reopens the node. Only admissibility of
		-- the lower bound is required, even when the reverse ordering changes
		-- the order in which the forward search sees optimal prefixes.
		label.distance, label.key = distance, distance + label.lower
		search.HeapUpdate(heap, label, label.pos or #heap + 1)
		return true
	end
	for i, id in ipairs(sources) do
		if slice and i % 16 == 1 then slice() end
		if not offer(id, 0) then return 0, pops end
	end
	if field.retired or field.busy or field.pops ~= snapshot then return 0, pops end
	local current
	local function visit(id, edge)
		if not valid(edge) then invalid = true; return false end
		return offer(id, current.distance + edge)
	end
	while heap[1] and heap[1].key < best do
		if pops >= maxPops then return heap[1].key, pops end
		current = search.HeapPop(heap)
		pops = pops + 1
		if checkpoint then checkpoint() end
		if field.retired or field.busy or field.pops ~= snapshot then return 0, pops end
		local tail = field.labels[current.id]
		if tail then best = math.min(best, current.distance + tail.distance) end
		if not tail or tail.pos then
			local finish = target[current.id]
			if finish then
				if not valid(finish) then return 0, pops end
				best = math.min(best, current.distance + finish)
			end
			if current.key < best then
				local complete = outgoing(current.id, visit)
				if invalid or field.retired or field.busy or field.pops ~= snapshot then return 0, pops end
				if complete == false or full then
					return math.min(best, current.key, heap[1] and heap[1].key or huge), pops
				end
			end
		end
	end
	return best, pops
end
