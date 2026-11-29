-- Adventure Hub (prefix S9): Lua helpers, loaded by the game at startup. Needs EEex.
-- Installed with EVALUATE_BUFFER: the %..% values below are filled in at install time.
-- (So no string.format here: its % codes would get in the way.)

-- Where each trip lands: the area and each party member's point, Player1 first.
--   0 the inn (the end of the opening), 1 Candlekeep, 2 Easthaven, 3 Targos.
S9_Dest = {
	[0] = { area = "S9HUB1", pts = { {%hub_x%,%hub_y%} } },
	[1] = { area = "%bg1_area%", pts = %bg1_pts% },
	[2] = { area = "%id1_area%", pts = %id1_pts% },
	[3] = { area = "%id2_area%", pts = %id2_pts% },
}

-- Move the whole party to destination n (see S9_Dest).
-- Called from scripts and dialogues as  EEex_LuaAction("S9_Go(1)")  or typed
-- straight into the console (it takes Lua) as  S9_Go(1).
-- Keep script calls to plain numbers: the engine compiles dialogue actions itself
-- when they run, and drops braces inside the string.
function S9_Go(n)
	local d = S9_Dest[n]
	if d then S9_MoveParty(d.area, d.pts) end
end

-- Raise each party member to at least xp experience (the start of a later campaign,
-- as a new game there would begin). Anyone who already has more keeps it. The
-- level-ups are left to the player, as with any XP. AddXPObject is an instant action.
function S9_RaiseXP(xp)
	for p = 0, 5 do
		local pc = EEex_Sprite_GetInPortrait(p)
		if pc then
			local have = EEex_Sprite_GetStat(pc, 44)   -- STATS.IDS 44: XP
			if have < xp then
				EEex_Action_ExecuteResponseStringOnAIBaseInstantly('AddXPObject(Myself,' .. (xp - have) .. ')', pc)
			end
		end
	end
end

-- Move the whole party into an area. pts lists where each party member lands, Player1
-- first, as {{x,y},{x,y},...}; with fewer than six, the rest stand in a small block
-- behind Player1.
-- What did not work: moves queued on party members during a cutscene never run
-- (ending the cutscene drops them), and ActionOverride issued through EEex's instant
-- call never reaches its target. LeaveAreaLUA is itself an instant action (INSTANT.IDS),
-- so each party member runs its own move instantly: no queue, no cutscene rules, and
-- only filled party slots. The exception is a caller that is itself a party member
-- (Player1 at the end of the opening, EEex_LuaAction_Object): it queues its own move,
-- which runs after its cutscene ends, rather than leaving mid-script. Typed into the
-- console (no caller), everyone moves instantly.
-- Player1 then centers the view on its landing point (queued, outside the cutscene);
-- the caller or the arrival area fades back in.
function S9_MoveParty(area, pts)
	local off = { {0,0}, {40,15}, {-40,15}, {0,40}, {40,55}, {-40,55} }
	local x0, y0 = pts[1][1], pts[1][2]
	local view = 'MoveViewPoint([' .. x0 .. '.' .. y0 .. '],INSTANT)'
	local caller = EEex_LuaAction_Object
	EEex_LuaAction_Object = nil   -- so a later console call does not reuse it
	for p = 0, 5 do
		local pc = EEex_Sprite_GetInPortrait(p)
		if pc then
			local pt = pts[p + 1] or { x0 + off[p + 1][1], y0 + off[p + 1][2] }
			local leave = 'LeaveAreaLUA("' .. area .. '","",[' .. pt[1] .. '.' .. pt[2] .. '],S)'
			if caller and caller.m_id == pc.m_id then
				if p == 0 then leave = leave .. ' ' .. view end
				EEex_Action_QueueResponseStringOnAIBase(leave, pc)
			else
				EEex_Action_ExecuteResponseStringOnAIBaseInstantly(leave, pc)
				if p == 0 then EEex_Action_QueueResponseStringOnAIBase(view, pc) end
			end
		end
	end
end
