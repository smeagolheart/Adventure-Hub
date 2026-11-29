// The portal Elminster opens. Talking to it asks where to go; each choice shows the
// view through it, and stepping through sets S9_PATH and starts S9CUTGO, which moves
// the party there. S9_PATH: 1 Candlekeep (BG1), 2 Easthaven (IWD1), 3 Targos (IWD2).
// %id1_ok% etc. are True() or False() at install, depending on which areas exist.

BEGIN S9PORT

IF ~True()~ THEN BEGIN s9_ask
  SAY @605
  IF ~%bg1_ok%~ THEN REPLY @521 GOTO s9_candlekeep
  IF ~%id1_ok%~ THEN REPLY @522 GOTO s9_easthaven
  IF ~%id2_ok%~ THEN REPLY @523 GOTO s9_targos
  IF ~~ THEN REPLY @604 EXIT
END

IF ~~ THEN BEGIN s9_candlekeep
  SAY @600
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_PATH","GLOBAL",1) ClearAllActions() StartCutSceneMode() StartCutScene("S9CUTGO")~ EXIT
  IF ~~ THEN REPLY @606 GOTO s9_ask
  IF ~~ THEN REPLY @604 EXIT
END

IF ~~ THEN BEGIN s9_easthaven
  SAY @601
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_PATH","GLOBAL",2) ClearAllActions() StartCutSceneMode() StartCutScene("S9CUTGO")~ EXIT
  IF ~~ THEN REPLY @606 GOTO s9_ask
  IF ~~ THEN REPLY @604 EXIT
END

IF ~~ THEN BEGIN s9_targos
  SAY @602
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_PATH","GLOBAL",3) ClearAllActions() StartCutSceneMode() StartCutScene("S9CUTGO")~ EXIT
  IF ~~ THEN REPLY @606 GOTO s9_ask
  IF ~~ THEN REPLY @604 EXIT
END
