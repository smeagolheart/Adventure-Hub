// The Nameless One easter egg NPC

BEGIN S9TNO

// Just got back up after being "killed"
IF ~Global("S9TNOSore","LOCALS",1)~ THEN BEGIN tno_killed
  SAY @1002
  IF ~~ THEN DO ~SetGlobal("S9TNOSore","LOCALS",0)~ GOTO tno_more
END

IF ~NumTimesTalkedTo(0)~ THEN BEGIN tno_hello
  SAY @1000
  ++ @1010 + tno_who
  ++ @1012 + tno_scars
  + ~Global("S9TNOTattoo","LOCALS",0)~ + @1013 + tno_tattoos
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1013 + tno_tattoos_again
  ++ @1014 + tno_how
  + ~Global("S9_PORTAL_OFFERED","GLOBAL",1)~ + @1025 + tno_portal
  ++ @1015 + tno_enemies
  ++ @1016 + tno_cantdie
  ++ @1018 + tno_bhaal
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1019 + tno_morte
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1024 + tno_luck
  ++ @1020 + tno_bye
END

IF ~NumTimesTalkedToGT(0)~ THEN BEGIN tno_back
  SAY @1001
  ++ @1010 + tno_who
  ++ @1012 + tno_scars
  + ~Global("S9TNOTattoo","LOCALS",0)~ + @1013 + tno_tattoos
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1013 + tno_tattoos_again
  ++ @1014 + tno_how
  + ~Global("S9_PORTAL_OFFERED","GLOBAL",1)~ + @1025 + tno_portal
  ++ @1015 + tno_enemies
  ++ @1016 + tno_cantdie
  ++ @1018 + tno_bhaal
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1019 + tno_morte
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1024 + tno_luck
  ++ @1020 + tno_bye
END

IF ~~ THEN BEGIN tno_more
  SAY @1003
  ++ @1010 + tno_who
  ++ @1012 + tno_scars
  + ~Global("S9TNOTattoo","LOCALS",0)~ + @1013 + tno_tattoos
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1013 + tno_tattoos_again
  ++ @1014 + tno_how
  + ~Global("S9_PORTAL_OFFERED","GLOBAL",1)~ + @1025 + tno_portal
  ++ @1015 + tno_enemies
  ++ @1016 + tno_cantdie
  ++ @1018 + tno_bhaal
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1019 + tno_morte
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1024 + tno_luck
  ++ @1020 + tno_bye
END

IF ~~ THEN BEGIN tno_who
  SAY @1030
  ++ @1011 + tno_name
  ++ @1021 + tno_more
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1024 + tno_luck
  ++ @1020 + tno_bye
END

IF ~~ THEN BEGIN tno_name
  SAY @1031
  IF ~~ THEN GOTO tno_more
END

IF ~~ THEN BEGIN tno_scars
  SAY @1032
  IF ~~ THEN GOTO tno_more
END

// He can't read his own back. Reading it to him tells him about Pharod and warns
// him off a skull (S9TNOTattoo); from then on you can ask whether he has met a talking
// skull, and wish him luck finding Pharod.
IF ~~ THEN BEGIN tno_tattoos
  SAY @1033
  ++ @1026 + tno_tattoos_go
  ++ @1021 + tno_more
END

IF ~~ THEN BEGIN tno_tattoos_go
  SAY @1045
  ++ @1022 DO ~SetGlobal("S9TNOTattoo","LOCALS",1)~ + tno_tattoos_read
  ++ @1023 + tno_more
END

IF ~~ THEN BEGIN tno_tattoos_read
  SAY @1041
  IF ~~ THEN GOTO tno_more
END

IF ~~ THEN BEGIN tno_tattoos_again
  SAY @1043
  IF ~~ THEN GOTO tno_more
END

IF ~~ THEN BEGIN tno_how
  SAY @1034
  IF ~~ THEN GOTO tno_more
END

IF ~~ THEN BEGIN tno_enemies
  SAY @1035
  IF ~~ THEN GOTO tno_more
END

IF ~~ THEN BEGIN tno_cantdie
  SAY @1036
  ++ @1017 + tno_curse
  ++ @1021 + tno_more
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1024 + tno_luck
  ++ @1020 + tno_bye
END

IF ~~ THEN BEGIN tno_curse
  SAY @1037
  IF ~~ THEN GOTO tno_more
END

IF ~~ THEN BEGIN tno_bhaal
  SAY @1038
  IF ~~ THEN GOTO tno_more
END

IF ~~ THEN BEGIN tno_morte
  SAY @1039
  IF ~~ THEN GOTO tno_more
END

IF ~~ THEN BEGIN tno_bye
  SAY @1040
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN tno_luck
  SAY @1042
  IF ~~ THEN EXIT
END

// Why the djinni's portal doesn't get him out either (Najim's side is in S9NAJIM.d).
// Only asked once Najim has offered the party a portal (S9_PORTAL_OFFERED).
IF ~~ THEN BEGIN tno_portal
  SAY @1044
  IF ~~ THEN GOTO tno_more
END
