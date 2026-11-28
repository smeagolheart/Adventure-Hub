// The portal Elminster opens. What you see through it depends on S9_PATH;
// stepping through starts S9CUTGO, which moves the party to that campaign's start.

BEGIN S9PORT

IF ~Global("S9_PATH","GLOBAL",1)~ THEN BEGIN s9_candlekeep
  SAY @600
  IF ~~ THEN REPLY @603 DO ~ClearAllActions() StartCutSceneMode() StartCutScene("S9CUTGO")~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END

IF ~Global("S9_PATH","GLOBAL",2)~ THEN BEGIN s9_easthaven
  SAY @601
  IF ~~ THEN REPLY @603 DO ~ClearAllActions() StartCutSceneMode() StartCutScene("S9CUTGO")~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END

IF ~Global("S9_PATH","GLOBAL",3)~ THEN BEGIN s9_targos
  SAY @602
  IF ~~ THEN REPLY @603 DO ~ClearAllActions() StartCutSceneMode() StartCutScene("S9CUTGO")~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END
