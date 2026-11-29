// Elminster: trapped in the inn like everyone else. He can part the mist for one
// destination at a time and opens a portal there (S9PORT1, S9PORT2 or S9PORT3, one look per destination).
// S9_PATH: 0 none chosen, 1 Candlekeep (BG1), 2 Easthaven (ID1), 3 Targos (ID2).
// %bg1_ok% etc. are True() or False() at install, depending on which campaigns exist.
// [%port_x%.%port_y%] is where the portal opens, worked out by areas.tpa.

BEGIN S9ELMIN

IF ~Global("S9_PATH","GLOBAL",0) Global("S9_ELMIN_MET","GLOBAL",0)~ THEN BEGIN s9_hello
  SAY @500
  IF ~~ THEN REPLY @501 DO ~SetGlobal("S9_ELMIN_MET","GLOBAL",1)~ GOTO s9_who
  IF ~~ THEN REPLY @502 DO ~SetGlobal("S9_ELMIN_MET","GLOBAL",1)~ GOTO s9_where
  IF ~~ THEN REPLY @503 EXIT
END

IF ~~ THEN BEGIN s9_who
  SAY @510
  IF ~~ THEN REPLY @502 GOTO s9_where
  IF ~~ THEN REPLY @512 GOTO s9_choose
END

IF ~~ THEN BEGIN s9_where
  SAY @511
  IF ~~ THEN REPLY @501 GOTO s9_who
  IF ~~ THEN REPLY @512 GOTO s9_choose
END

// Also where the conversation starts once you have met him and no door is open.
IF ~Global("S9_PATH","GLOBAL",0) Global("S9_ELMIN_MET","GLOBAL",1)~ THEN BEGIN s9_choose
  SAY @520
  IF ~%bg1_ok%~ THEN REPLY @521 DO ~SetGlobal("S9_PATH","GLOBAL",1) CreateCreature("S9PORT1",[%port_x%.%port_y%],S)~ GOTO s9_opened
  IF ~%id1_ok%~ THEN REPLY @522 DO ~SetGlobal("S9_PATH","GLOBAL",2) CreateCreature("S9PORT2",[%port_x%.%port_y%],S)~ GOTO s9_opened
  IF ~%id2_ok%~ THEN REPLY @523 DO ~SetGlobal("S9_PATH","GLOBAL",3) CreateCreature("S9PORT3",[%port_x%.%port_y%],S)~ GOTO s9_opened
  IF ~~ THEN REPLY @524 EXIT
END

IF ~~ THEN BEGIN s9_opened
  SAY @530
  IF ~~ THEN EXIT
END

// A door is open.
IF ~GlobalGT("S9_PATH","GLOBAL",0)~ THEN BEGIN s9_open
  SAY @540
  IF ~~ THEN REPLY @541 DO ~SetGlobal("S9_PATH","GLOBAL",0) ActionOverride("S9PORT1",DestroySelf()) ActionOverride("S9PORT2",DestroySelf()) ActionOverride("S9PORT3",DestroySelf())~ GOTO s9_choose
  IF ~~ THEN REPLY @542 EXIT
END
