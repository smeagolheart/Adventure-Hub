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
// S9_DEPARTED records the last destination (1, 2, 3, 4 for Amn, 5 back where the party
// came from, 6 Dragon's Eye).

BEGIN S9PORT

// At the start: the level-1 doors and Amn.
IF ~Global("S9_GATE","GLOBAL",0)~ THEN BEGIN s9_ask
  SAY @605
  IF ~%bg1_ok%~ THEN REPLY @521 GOTO s9_candlekeep
  IF ~%id1_ok%~ THEN REPLY @522 GOTO s9_easthaven
  IF ~%id2_ok%~ THEN REPLY @523 GOTO s9_targos
  IF ~%bg2_ok%~ THEN REPLY @526 GOTO s9_amn
  IF ~~ THEN REPLY @604 EXIT
END

// At the first gate (S9_GATE 1): never a level-1 start again. Amn, and the way back
// to where the party came from (S9_RETURN: its places are stored). The first gate's
// side trips will be added here.
IF ~Global("S9_GATE","GLOBAL",1)~ THEN BEGIN s9_ask_gate1
  SAY @606
  IF ~%de_ok% Global("D5_IWD_REAL","GLOBAL",0) Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)~ THEN REPLY @527 GOTO s9_dragoneye
  IF ~%bg2_ok%~ THEN REPLY @526 GOTO s9_amn
  IF ~Global("S9_RETURN","GLOBAL",1)~ THEN REPLY @590 GOTO s9_back
  IF ~~ THEN REPLY @604 EXIT
END

// Dragon's Eye (component 22, dragoneye/): only for a party that has never been to
// Icewind Dale (D5_IWD_REAL 0, IWD_EET_Integration's own rule for his version) and
// hasn't done it yet. The party's stored places are kept: Najim at Dragon's Eye takes
// them back there. The world map is off for the visit.
IF ~~ THEN BEGIN s9_dragoneye
  SAY @608
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",6) SetGlobal("S9_DE_VISIT","GLOBAL",1)
    SetGlobal("D5_EET_IWD","GLOBAL",1) SetWorldmap("BGMAP")
    ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GODE",TRUE)~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END

// Back where the party came from (S9GOBACK.baf restores the stored places).
IF ~~ THEN BEGIN s9_back
  SAY @591
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",5) SetGlobal("S9_RETURN","GLOBAL",0)
    ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GOBACK",TRUE)~ EXIT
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
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",4) SetGlobal("S9_RETURN","GLOBAL",0)
    SetGlobal("S9_TO_AMN","GLOBAL",1) FadeToColor([20.0],0)~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END
