// The mist, at the very start of a new game (S9YARD's script starts this).
// Follow the lamps: the opening plays and the party enters the inn.
// Keep to the road: straight to Candlekeep, where BG1 itself would have started.
// The trip to Candlekeep is S9GO1, the same as the portal's; it clears the weather
// and removes the mist. The mist is an invisible speaker (a copy of CUTSPY).

BEGIN S9MIST

IF ~True()~ THEN BEGIN s9_mist
  SAY @800
  IF ~~ THEN REPLY @801 DO ~ClearAllActions() StartCutSceneMode() StartCutScene("S9CUT01") DestroySelf()~ EXIT
  IF ~~ THEN REPLY @802 DO ~SetGlobal("S9_SKIPPED_HUB","GLOBAL",1)
    ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GO1",TRUE)~ EXIT
END
