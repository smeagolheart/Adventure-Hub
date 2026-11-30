// The Nameless One easter egg NPC

BEGIN S9TNO

// Just got back up after being "killed"
IF ~Global("S9TNOSore","LOCALS",1)~ THEN BEGIN tno_killed
  SAY @1002
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~SetGlobal("S9TNOSore","LOCALS",0) IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN DO ~SetGlobal("S9TNOSore","LOCALS",0)~ GOTO tno_more_short
END

IF ~NumTimesTalkedTo(0)~ THEN BEGIN tno_hello
  SAY @1000
  ++ @1010 + tno_who
  ++ @1027 + tno_know
  + ~Global("S9_GATE","GLOBAL",1)~ + @1028 + tno_adv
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

// Back at the first gate (S9_GATE 1), once: he greets the party as a returning face.
// The first time he meets a party at all, he says hello as usual.
IF ~Global("S9_GATE","GLOBAL",1) Global("S9TNOBack","LOCALS",0) NumTimesTalkedToGT(0)~ THEN BEGIN tno_return
  SAY @1005
  ++ @1010 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_who
  ++ @1027 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_know
  ++ @1028 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_adv
  ++ @1012 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_scars
  + ~Global("S9TNOTattoo","LOCALS",0)~ + @1013 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_tattoos
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1013 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_tattoos_again
  ++ @1014 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_how
  + ~Global("S9_PORTAL_OFFERED","GLOBAL",1)~ + @1025 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_portal
  ++ @1015 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_enemies
  ++ @1016 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_cantdie
  ++ @1018 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_bhaal
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1019 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_morte
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1024 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_luck
  ++ @1020 DO ~SetGlobal("S9TNOBack","LOCALS",1)~ + tno_bye
END

IF ~NumTimesTalkedToGT(0)~ THEN BEGIN tno_back
  SAY @1001
  ++ @1010 + tno_who
  ++ @1027 + tno_know
  + ~Global("S9_GATE","GLOBAL",1)~ + @1028 + tno_adv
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
  ++ @1027 + tno_know
  + ~Global("S9_GATE","GLOBAL",1)~ + @1028 + tno_adv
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

// After his first two "Anything else? Ask away...", just "Anything else?"
// (S9TNOMore counts them).
IF ~~ THEN BEGIN tno_more_short
  SAY @1004
  ++ @1010 + tno_who
  ++ @1027 + tno_know
  + ~Global("S9_GATE","GLOBAL",1)~ + @1028 + tno_adv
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
  + ~GlobalLT("S9TNOMore","LOCALS",2)~ + @1021 DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ + tno_more
  + ~GlobalGT("S9TNOMore","LOCALS",1)~ + @1021 + tno_more_short
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1024 + tno_luck
  ++ @1020 + tno_bye
END

IF ~~ THEN BEGIN tno_name
  SAY @1031
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

IF ~~ THEN BEGIN tno_scars
  SAY @1032
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

// He can't read his own back. Reading it to him tells him about Pharod and warns
// him off a skull (S9TNOTattoo); from then on you can ask whether he has met a talking
// skull, and wish him luck finding Pharod.
IF ~~ THEN BEGIN tno_tattoos
  SAY @1033
  ++ @1026 + tno_tattoos_go
  + ~GlobalLT("S9TNOMore","LOCALS",2)~ + @1021 DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ + tno_more
  + ~GlobalGT("S9TNOMore","LOCALS",1)~ + @1021 + tno_more_short
END

IF ~~ THEN BEGIN tno_tattoos_go
  SAY @1045
  ++ @1022 DO ~SetGlobal("S9TNOTattoo","LOCALS",1)~ + tno_tattoos_read
  + ~GlobalLT("S9TNOMore","LOCALS",2)~ + @1023 DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ + tno_more
  + ~GlobalGT("S9TNOMore","LOCALS",1)~ + @1023 + tno_more_short
END

IF ~~ THEN BEGIN tno_tattoos_read
  SAY @1041
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

IF ~~ THEN BEGIN tno_tattoos_again
  SAY @1043
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

IF ~~ THEN BEGIN tno_how
  SAY @1034
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

IF ~~ THEN BEGIN tno_enemies
  SAY @1035
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

IF ~~ THEN BEGIN tno_cantdie
  SAY @1036
  ++ @1017 + tno_curse
  + ~GlobalLT("S9TNOMore","LOCALS",2)~ + @1021 DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ + tno_more
  + ~GlobalGT("S9TNOMore","LOCALS",1)~ + @1021 + tno_more_short
  + ~Global("S9TNOTattoo","LOCALS",1)~ + @1024 + tno_luck
  ++ @1020 + tno_bye
END

IF ~~ THEN BEGIN tno_curse
  SAY @1037
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

IF ~~ THEN BEGIN tno_bhaal
  SAY @1038
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

IF ~~ THEN BEGIN tno_morte
  SAY @1039
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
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
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

IF ~~ THEN BEGIN tno_know
  SAY @1046
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END

// "Want to hear about my adventures?" Only once the party has come back (S9_GATE 1).
IF ~~ THEN BEGIN tno_adv
  SAY @1046
  ++ @1029 + tno_adv2
  + ~GlobalLT("S9TNOMore","LOCALS",2)~ + @1021 DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ + tno_more
  + ~GlobalGT("S9TNOMore","LOCALS",1)~ + @1021 + tno_more_short
END

IF ~~ THEN BEGIN tno_adv2
  SAY @1048
  IF ~GlobalLT("S9TNOMore","LOCALS",2)~ THEN DO ~IncrementGlobal("S9TNOMore","LOCALS",1)~ GOTO tno_more
  IF ~GlobalGT("S9TNOMore","LOCALS",1)~ THEN GOTO tno_more_short
END
