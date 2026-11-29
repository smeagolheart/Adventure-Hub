// The mist, at the very start of a new game (S9YARD's script starts this).
// Follow the lamps: the opening plays and the party enters the inn.
// Keep to the road: straight to Candlekeep, where BG1 itself would have started.
// The mist is an invisible speaker (a copy of CUTSPY) and goes away either way.

BEGIN S9MIST

IF ~True()~ THEN BEGIN s9_mist
  SAY @800
  IF ~~ THEN REPLY @801 DO ~ClearAllActions() StartCutSceneMode() StartCutScene("S9CUT01") DestroySelf()~ EXIT
  IF ~~ THEN REPLY @802 DO ~SetGlobal("S9_SKIPPED_HUB","GLOBAL",1)
    StartCutSceneMode() FadeToColor([20.0],0) Wait(1)
    EndCutSceneMode()
    EEex_LuaAction("S9_Go(1)")
    FadeFromColor([20.0],0)
    DestroySelf()~ EXIT
END
