-- Adventure Hub (prefix S9): Lua helpers, loaded by the game at startup. Needs EEex.

-- Move the whole party into an area, and optionally fade back in on arrival.
-- pts lists where each party member lands, Player1 first, as {{x,y},{x,y},...}.
-- With fewer than six points, the rest stand in a small block behind Player1.
-- Each party member gets its own LeaveAreaLUA queued, the way ModronMaze's MZ_Return
-- does it: no ActionOverride, so empty party slots are skipped. Anything already in a
-- party member's action list is cleared first (ClearActions is an instant action), so
-- a leftover move cannot run before or after ours. The party member running this
-- (EEex_LuaAction_Object, when it is one) is not cleared, or it would wipe its own
-- move. A failed clear is ignored: the move still goes ahead.
-- Player1 then centers the view on its landing point before fading in, so the
-- screen does not open on the area's top left corner.
-- Called from scripts as
--   EEex_LuaAction("S9_MoveParty('S9HUB1',{{1035,919}},1)")
-- or typed straight into the console (it takes Lua) as
--   S9_MoveParty("S9HUB1",{{1035,919}},1)
function S9_MoveParty(area, pts, fadeIn)
	local off = { {0,0}, {40,15}, {-40,15}, {0,40}, {40,55}, {-40,55} }
	local x0, y0 = pts[1][1], pts[1][2]
	for p = 0, 5 do
		local pc = EEex_Sprite_GetInPortrait(p)
		if pc then
			local caller = EEex_LuaAction_Object
			if not (caller and caller.m_id == pc.m_id) then
				pcall(EEex_Action_ExecuteResponseStringOnAIBaseInstantly, 'ClearActions(Myself)', pc)
			end
			local pt = pts[p + 1] or { x0 + off[p + 1][1], y0 + off[p + 1][2] }
			local act = string.format('LeaveAreaLUA("%s","",[%d.%d],S)', area, pt[1], pt[2])
			if p == 0 and fadeIn == 1 then
				act = act .. string.format(' MoveViewPoint([%d.%d],INSTANT) FadeFromColor([15.0],0)', x0, y0)
			end
			EEex_Action_QueueResponseStringOnAIBase(act, pc)
		end
	end
end
