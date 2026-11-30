// The portal Najim opens. Talking to it asks where to go; choosing shows the view
// through it, and "Step through" takes the party there. Talk to it again to choose again.
// %bg1_ok% etc. are True() or False() at install: whether the portal offers that door
// (hub/portal.tpa). Candlekeep and Amn are always offered; each Icewind Dale door only
// when its component is installed.
//
// Each door starts its trip cutscene (hub/baf/S9GO1.baf to S9GO3.baf), which fades
// out, moves the whole party and fades back in. Amn instead hands over to the inn's
// script (S9_TO_AMN in S9HUB1.baf), which raises the party's XP and starts EET's own
// way to Shadows of Amn.
// S9_DEPARTED records the last destination (1, 2, 3, or 4 for Amn).

BEGIN S9PORT

IF ~True()~ THEN BEGIN s9_ask
  SAY @605
  IF ~%bg1_ok%~ THEN REPLY @521 GOTO s9_candlekeep
  IF ~%id1_ok%~ THEN REPLY @522 GOTO s9_easthaven
  IF ~%id2_ok%~ THEN REPLY @523 GOTO s9_targos
  IF ~%bg2_ok%~ THEN REPLY @526 GOTO s9_amn
  IF ~~ THEN REPLY @604 EXIT
END

IF ~~ THEN BEGIN s9_candlekeep
  SAY @600
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",1)
    ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GO1",TRUE)~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END

IF ~~ THEN BEGIN s9_easthaven
  SAY @601
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",2)
    ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GO2",TRUE)~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END

IF ~~ THEN BEGIN s9_targos
  SAY @602
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",3)
    ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GO3",TRUE)~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END

// Shadows of Amn: see the note at the top.
IF ~~ THEN BEGIN s9_amn
  SAY @607
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",4)
    SetGlobal("S9_TO_AMN","GLOBAL",1) FadeToColor([20.0],0)~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END
