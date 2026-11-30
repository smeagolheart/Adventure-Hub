// Najim at Dragon's Eye (S9NAJDE): a Najim in human form, out of time like the others,
// waiting by the cave's entrance for a BG1 party the hub's portal sent here. He takes
// them back where they stood before the hub (S9GODEBK.baf), with the world map back
// on. Once Yxunomei is dead he notices, without naming anything.

BEGIN S9NAJDE

IF ~!Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)~ THEN BEGIN nde_done
  SAY @993
  IF ~~ THEN REPLY @982 GOTO nde_back
  IF ~~ THEN REPLY @968 GOTO nde_help
  IF ~~ THEN REPLY @984 GOTO nde_wait
END

IF ~True()~ THEN BEGIN nde_hello
  SAY @992
  IF ~~ THEN REPLY @982 GOTO nde_back
  IF ~~ THEN REPLY @968 GOTO nde_help
  IF ~~ THEN REPLY @984 GOTO nde_wait
END

IF ~~ THEN BEGIN nde_help
  SAY @969
  IF ~~ THEN REPLY @982 GOTO nde_back
  IF ~~ THEN REPLY @984 GOTO nde_wait
END

IF ~~ THEN BEGIN nde_wait
  SAY @985
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN nde_back
  SAY @983
  IF ~~ THEN DO ~SetWorldmap("WORLDMAP") ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GODEBK",TRUE)~ EXIT
END
