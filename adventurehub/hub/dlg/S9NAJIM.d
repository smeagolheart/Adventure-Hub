// Najim, the djinni from the Black Pits: free of every geas now, yet held by the inn
// like everyone else. He can part the mist and opens a portal (S9PORT); where it
// leads is chosen by talking to the portal itself.
// S9_PORTAL_OFFERED: 1 once he has offered the portal (the Nameless One only talks
// about it after that). S9_PORTAL: 1 once he has opened it.
// "Who's that over there?" only comes up when the Nameless One is in the tavern
// (component 1 spawns him and sets S9_TNO_SPAWNED).
// Coming back at the first gate (S9_GATE 1): the Najim in Ulgoth's Beard (S9NAJUB.d)
// sends the party here. A party he has met before gets "You've returned!" once
// (S9_NAJIM_BACK 0 to 1), then the return list (s9_back_more) every time after.

BEGIN S9NAJIM

IF ~Global("S9_NAJIM_MET","GLOBAL",0)~ THEN BEGIN s9_hello
  SAY @500
  IF ~~ THEN REPLY @501 DO ~SetGlobal("S9_NAJIM_MET","GLOBAL",1)~ GOTO s9_who
  IF ~~ THEN REPLY @502 DO ~SetGlobal("S9_NAJIM_MET","GLOBAL",1)~ GOTO s9_where
  IF ~~ THEN REPLY @549 DO ~SetGlobal("S9_NAJIM_MET","GLOBAL",1)~ GOTO s9_know
  IF ~Global("S9_TNO_SPAWNED","GLOBAL",1)~ THEN REPLY @700 DO ~SetGlobal("S9_NAJIM_MET","GLOBAL",1)~ GOTO s9_tno
  IF ~Global("S9_NAJUB_SENT","GLOBAL",1)~ THEN REPLY @563 DO ~SetGlobal("S9_NAJIM_MET","GLOBAL",1)~ GOTO s9_sent
  IF ~~ THEN REPLY @503 EXIT
END

// Coming back (the first gate). The return list is the same in both states.
IF ~Global("S9_GATE","GLOBAL",1) Global("S9_NAJIM_MET","GLOBAL",1) Global("S9_NAJIM_BACK","GLOBAL",0)~ THEN BEGIN s9_back
  SAY @560
  IF ~Global("S9_NAJUB_SENT","GLOBAL",1)~ THEN REPLY @563 DO ~SetGlobal("S9_NAJIM_BACK","GLOBAL",1)~ GOTO s9_sent
  IF ~~ THEN REPLY @567 DO ~SetGlobal("S9_NAJIM_BACK","GLOBAL",1)~ GOTO s9_changed
  IF ~~ THEN REPLY @569 DO ~SetGlobal("S9_NAJIM_BACK","GLOBAL",1)~ GOTO s9_long
  IF ~~ THEN REPLY @571 DO ~SetGlobal("S9_NAJIM_BACK","GLOBAL",1)~ GOTO s9_adv
  IF ~Global("S9_TNO_SPAWNED","GLOBAL",1)~ THEN REPLY @573 DO ~SetGlobal("S9_NAJIM_BACK","GLOBAL",1)~ GOTO s9_still
  IF ~~ THEN REPLY @575 DO ~SetGlobal("S9_NAJIM_BACK","GLOBAL",1)~ GOTO s9_now
  IF ~Global("S9_RETURN","GLOBAL",1)~ THEN REPLY @580 DO ~SetGlobal("S9_NAJIM_BACK","GLOBAL",1)~ GOTO s9_sendback
  IF ~~ THEN REPLY @582 DO ~SetGlobal("S9_NAJIM_BACK","GLOBAL",1)~ GOTO s9_willbe
  IF ~~ THEN REPLY @503 DO ~SetGlobal("S9_NAJIM_BACK","GLOBAL",1)~ EXIT
END

IF ~Global("S9_GATE","GLOBAL",1) Global("S9_NAJIM_MET","GLOBAL",1) Global("S9_NAJIM_BACK","GLOBAL",1)~ THEN BEGIN s9_back_more
  SAY @562
  IF ~Global("S9_NAJUB_SENT","GLOBAL",1)~ THEN REPLY @563 GOTO s9_sent
  IF ~~ THEN REPLY @567 GOTO s9_changed
  IF ~~ THEN REPLY @569 GOTO s9_long
  IF ~~ THEN REPLY @571 GOTO s9_adv
  IF ~Global("S9_TNO_SPAWNED","GLOBAL",1)~ THEN REPLY @573 GOTO s9_still
  IF ~~ THEN REPLY @575 GOTO s9_now
  IF ~Global("S9_RETURN","GLOBAL",1)~ THEN REPLY @580 GOTO s9_sendback
  IF ~~ THEN REPLY @582 GOTO s9_willbe
  IF ~~ THEN REPLY @501 GOTO s9_who
  IF ~~ THEN REPLY @503 EXIT
END

// "You sent me here!"
IF ~~ THEN BEGIN s9_sent
  SAY @564
  IF ~~ THEN REPLY @565 GOTO s9_sent2
  IF ~~ THEN REPLY @503 EXIT
END

IF ~~ THEN BEGIN s9_sent2
  SAY @566
  IF ~~ THEN GOTO s9_sent3
END

IF ~~ THEN BEGIN s9_sent3
  SAY @584
  IF ~~ THEN GOTO s9_back_more
END

IF ~~ THEN BEGIN s9_changed
  SAY @568
  IF ~~ THEN GOTO s9_back_more
END

IF ~~ THEN BEGIN s9_long
  SAY @570
  IF ~~ THEN GOTO s9_back_more
END

IF ~~ THEN BEGIN s9_adv
  SAY @572
  IF ~~ THEN GOTO s9_back_more
END

IF ~~ THEN BEGIN s9_still
  SAY @574
  IF ~~ THEN GOTO s9_back_more
END

// "What now?" The portal shows the first gate's doors now (S9PORT.d). If it was
// never opened (the party kept to the road at the start), he opens it here.
IF ~~ THEN BEGIN s9_now
  SAY @576
  IF ~Global("S9_PORTAL","GLOBAL",0)~ THEN REPLY @525 DO ~SetGlobal("S9_PORTAL_OFFERED","GLOBAL",1) SetGlobal("S9_PORTAL","GLOBAL",1) CreateCreature("S9PORT",[%port_x%.%port_y%],S)~ GOTO s9_opened2
  IF ~Global("S9_PORTAL","GLOBAL",1)~ THEN REPLY @577 EXIT
  IF ~~ THEN REPLY @503 GOTO s9_back_more
END

IF ~~ THEN BEGIN s9_opened2
  SAY @578
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN s9_sendback
  SAY @581
  IF ~~ THEN GOTO s9_back_more
END

IF ~~ THEN BEGIN s9_willbe
  SAY @583
  IF ~~ THEN GOTO s9_back_more
END

IF ~~ THEN BEGIN s9_who
  SAY @510
  IF ~Global("S9_PORTAL","GLOBAL",0)~ THEN REPLY @512 GOTO s9_offer
  IF ~~ THEN REPLY @502 GOTO s9_where
  IF ~Global("S9_TNO_SPAWNED","GLOBAL",1)~ THEN REPLY @700 GOTO s9_tno
  IF ~~ THEN REPLY @549 GOTO s9_know
  IF ~~ THEN REPLY @503 EXIT
END

IF ~~ THEN BEGIN s9_where
  SAY @511
  IF ~Global("S9_PORTAL","GLOBAL",0)~ THEN REPLY @512 GOTO s9_offer
  IF ~~ THEN REPLY @501 GOTO s9_who
  IF ~Global("S9_TNO_SPAWNED","GLOBAL",1)~ THEN REPLY @700 GOTO s9_tno
  IF ~~ THEN REPLY @549 GOTO s9_know
  IF ~~ THEN REPLY @503 EXIT
END

// Also where the conversation starts once you have met him and the portal is closed.
IF ~Global("S9_NAJIM_MET","GLOBAL",1) Global("S9_PORTAL","GLOBAL",0)~ THEN BEGIN s9_offer
  SAY @520
  IF ~~ THEN REPLY @525 DO ~SetGlobal("S9_PORTAL_OFFERED","GLOBAL",1) SetGlobal("S9_PORTAL","GLOBAL",1) CreateCreature("S9PORT",[%port_x%.%port_y%],S)~ GOTO s9_opened
  IF ~~ THEN REPLY @545 DO ~SetGlobal("S9_PORTAL_OFFERED","GLOBAL",1)~ GOTO s9_self
  IF ~~ THEN REPLY @524 DO ~SetGlobal("S9_PORTAL_OFFERED","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN s9_opened
  SAY @530
  IF ~~ THEN EXIT
END

// The portal is open.
IF ~Global("S9_NAJIM_MET","GLOBAL",1) Global("S9_PORTAL","GLOBAL",1)~ THEN BEGIN s9_open
  SAY @540
  IF ~~ THEN REPLY @501 GOTO s9_who
  IF ~~ THEN REPLY @502 GOTO s9_where
  IF ~Global("S9_TNO_SPAWNED","GLOBAL",1)~ THEN REPLY @700 GOTO s9_tno
  IF ~~ THEN REPLY @545 GOTO s9_self
  IF ~~ THEN REPLY @549 GOTO s9_know
  IF ~~ THEN REPLY @542 EXIT
END

// Why the portal doesn't get him out, or anyone else the inn keeps: it opens only
// onto the paths of those who came in with somewhere still to go. Everyone in the inn
// gets a line like this (the Nameless One's is in his dialogue).
IF ~~ THEN BEGIN s9_self
  SAY @546
  IF ~Global("S9_TNO_SPAWNED","GLOBAL",1)~ THEN REPLY @547 GOTO s9_self_tno
  IF ~Global("S9_PORTAL","GLOBAL",0)~ THEN REPLY @525 DO ~SetGlobal("S9_PORTAL","GLOBAL",1) CreateCreature("S9PORT",[%port_x%.%port_y%],S)~ GOTO s9_opened
  IF ~~ THEN REPLY @501 GOTO s9_who
  IF ~~ THEN REPLY @549 GOTO s9_know
  IF ~~ THEN REPLY @503 EXIT
END

IF ~~ THEN BEGIN s9_self_tno
  SAY @548
  IF ~Global("S9_PORTAL","GLOBAL",0)~ THEN REPLY @525 DO ~SetGlobal("S9_PORTAL","GLOBAL",1) CreateCreature("S9PORT",[%port_x%.%port_y%],S)~ GOTO s9_opened
  IF ~~ THEN REPLY @501 GOTO s9_who
  IF ~~ THEN REPLY @549 GOTO s9_know
  IF ~~ THEN REPLY @503 EXIT
END

// The Nameless One (see above).
IF ~~ THEN BEGIN s9_tno
  SAY @701
  IF ~Global("S9_PORTAL","GLOBAL",0)~ THEN REPLY @512 GOTO s9_offer
  IF ~~ THEN REPLY @501 GOTO s9_who
  IF ~~ THEN REPLY @502 GOTO s9_where
  IF ~~ THEN REPLY @549 GOTO s9_know
  IF ~~ THEN REPLY @503 EXIT
END

// "Do you know who I am?"
IF ~~ THEN BEGIN s9_know
  SAY @550
  IF ~Global("S9_PORTAL","GLOBAL",0)~ THEN REPLY @512 GOTO s9_offer
  IF ~~ THEN REPLY @501 GOTO s9_who
  IF ~~ THEN REPLY @502 GOTO s9_where
  IF ~~ THEN REPLY @503 EXIT
END
