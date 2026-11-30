// Najim at Durlag's Tower (S9NAJDT): he waits by the tower's door while an Icewind
// Dale party is visiting, and is their way back to Ulgoth's Beard (the world map is
// off for them). Once they're done there (the Demon Knight, deathk, is dead, or they
// carry the Soultaker, DAGG10), he says so.
// Carrying the Soultaker, they land in the quiet house and he leaves them there: he
// has "something to do first", and is gone from the village tavern until the cult's
// wizard is dead, or a day later (S9_NAJUB_AWAY, S9BG1001X.baf). That way nobody asks
// him for help with the cult's attack, which the village starts as the party steps
// out with the dagger.
// Nothing here names the demon: a late reveal the party may not have reached.

BEGIN S9NAJDT

IF ~OR(2) Dead("deathk") PartyHasItem("DAGG10")~ THEN BEGIN ndt_done
  SAY @980
  IF ~~ THEN REPLY @982 GOTO ndt_pick
  IF ~~ THEN REPLY @968 GOTO ndt_help
  IF ~~ THEN REPLY @984 GOTO ndt_wait
END

IF ~True()~ THEN BEGIN ndt_hello
  SAY @981
  IF ~~ THEN REPLY @982 GOTO ndt_pick
  IF ~~ THEN REPLY @968 GOTO ndt_help
  IF ~~ THEN REPLY @984 GOTO ndt_wait
END

IF ~~ THEN BEGIN ndt_help
  SAY @969
  IF ~~ THEN REPLY @982 GOTO ndt_pick
  IF ~~ THEN REPLY @984 GOTO ndt_wait
END

IF ~~ THEN BEGIN ndt_wait
  SAY @985
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN ndt_pick
  SAY @990
  IF ~PartyHasItem("DAGG10")~ THEN GOTO ndt_away
  IF ~!PartyHasItem("DAGG10")~ THEN GOTO ndt_back
END

IF ~~ THEN BEGIN ndt_away
  SAY @975
  IF ~~ THEN DO ~SetGlobal("S9_NAJUB_AWAY","GLOBAL",1) SetGlobalTimer("S9_NAJUB_AWAYT","GLOBAL",ONE_DAY)
    ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GODTBK",TRUE)~ EXIT
END

IF ~~ THEN BEGIN ndt_back
  SAY @983
  IF ~~ THEN DO ~ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GODTBK",TRUE)~ EXIT
END
