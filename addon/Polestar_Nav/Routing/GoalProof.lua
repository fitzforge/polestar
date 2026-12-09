-- Retaining a goal field must preserve the route the ordinary entrance A* draws.
-- Copyright (c) 2026 The Polestar authors. GPL-3.0-or-later.
local ns = select(2, ...)
local slice = ns.Path and ns.Path.Checkpoint
local GoalProof = {}
ns.GoalProof = GoalProof

local function finiteCost(value)
	return type(value) == "number" and value >= 0 and value < math.huge
end

-- Compare paths summed in opposite orders only within this price range. The
-- normal forward search can still price arbitrarily expensive danger profiles.
GoalProof.costLimit = 65536
function GoalProof.Tolerance(st, lifts)
	-- A simple path visits at most 4096 entrances per tile, all lifts and
	-- both endpoints. Each binary64 addition near the ceiling can lose at
	-- most one ulp. Allow for both sums, the join and the priority comparison.
	local terms = st.D.nx * st.ny * 4096 + #lifts + 2
	return math.max(1e-8, 8 * terms * 2^-52 * GoalProof.costLimit)
end

-- Call only after certifying a unique optimum over every possible start connector.
-- On its chosen path the open priority of every prefix must be no greater than
-- that of the next. Then forward A* has an optimal prefix open before it could
-- settle any later vertex with a worse cost, including the virtual goal. The
-- check matters on packed edges: their rounding can make the game's octile
-- heuristic inconsistent even when both endpoint estimates are lower bounds.
-- The forward search seeds all starts at once. Its virtual goal has h = 0.
function GoalProof.Compatible(route, field, forwardH, sourceCost)
	if not route or not route[1] or not finiteCost(sourceCost) or sourceCost > GoalProof.costLimit then return false end
	local cost, h = sourceCost, forwardH(route[1])
	for i, id in ipairs(route) do
		if slice and i % 16 == 1 then slice() end
		local label, nextId = field.labels[id], route[i+1]
		if not label or (label.following and label.following.id) ~= nextId then return false end
		local edge, nextH = label.cost, nextId and forwardH(nextId) or 0
		if not finiteCost(h) or not finiteCost(nextH) or not finiteCost(edge) then return false end
		local nextCost = cost + edge
		if nextCost > GoalProof.costLimit or h > edge + nextH or cost + h > nextCost + nextH then return false end
		cost, h = nextCost, nextH
	end
	return true
end
