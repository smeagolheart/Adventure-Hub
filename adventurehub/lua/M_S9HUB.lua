-- Adventure Hub (prefix S9): Lua helpers, loaded by the game at startup. Needs EEex.

-- Move the whole party to a point in an area, and optionally fade back in on arrival.
-- Each party member gets its own LeaveAreaLUA queued, the way ModronMaze's MZ_Return
-- does it: no ActionOverride, so empty party slots are skipped and nobody's action
-- queue is wiped (moving the party with ActionOverride from a cutscene left a solo
-- character standing in the yard).
-- Called from scripts as  EEex_LuaAction("S9_MoveParty('S9HUB1',1035,919,1)")
function S9_MoveParty(area, x, y, fadeIn)
	local off = { {0,0}, {40,15}, {-40,15}, {0,40}, {40,55}, {-40,55} }
	for p = 0, 5 do
		local pc = EEex_Sprite_GetInPortrait(p)
		if pc then
			local act = string.format('LeaveAreaLUA("%s","",[%d.%d],0)', area, x + off[p + 1][1], y + off[p + 1][2])
			if p == 0 and fadeIn == 1 then
				act = act .. ' Wait(1) MoveViewObject(Player1,INSTANT) FadeFromColor([20.0],0)'
			end
			EEex_Action_QueueResponseStringOnAIBase(act, pc)
		end
	end
end
