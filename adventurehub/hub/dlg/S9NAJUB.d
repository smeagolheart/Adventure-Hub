// Najim in Ulgoth's Beard (S9NAJUB): Najim himself, in human form, sitting in the
// village's tavern (BG1001). He is out of time compared with the Najim held in the hub
// and not in touch with him, so he doesn't know the party, though they look familiar.
// He sends people places; it's his thing. Once the party has asked him something, the
// offer comes up, and he sends them (S9GOUB.baf) the way Shandalar sends a party to
// Ice Island. They land in the hub's tavern, at its first gate (S9_GATE 1).
//   S9_NJUB_ASKED (LOCALS)  1 once the party has asked him anything: the offer shows.
//   S9_NAJUB_SENT           1 once he has sent the party (he greets them differently).
//   S9_NJUB_AFTER (LOCALS)  1 once he has greeted them after a trip.
//   S9_RETURN               1 while the portal can take the party back where it was
//                           (StorePartyLocations() has their places).
//   "You're a djinni, aren't you?" only for a party that knows him from the hub
//   (S9_NAJIM_MET): he laughs it off, a little too loudly.
//   S9_IWD_VISIT            1 during an Icewind Dale party's visit: the states just
//                           below take over (see there).
//   S9_NAJIM_BACK           0 lets the held Najim greet a party he met before as
//                           returning; a party that never met him gets his first
//                           meeting instead.

BEGIN S9NAJUB

// An Icewind Dale party's visit (S9_IWD_VISIT 1; set by Najim in Kuldahar, in the
// crossing component, crossing/S9NAJKU.d). This Najim is the one who came along with
// them: he knows them. He sends them home (to Kuldahar, RestorePartyLocations()) or to
// Durlag's Tower once they've heard of it (Hurgan or Ike reveal it). He won't carry the
// Soultaker out of this world. His rule for everything else: he gets you there and
// back; what happens in between is yours. Nothing names the demon.
// These states come first, so they take over for the whole visit.

IF ~Global("S9_IWD_VISIT","GLOBAL",1) Global("S9_NAJUB_WASAWAY","GLOBAL",1)~ THEN BEGIN njub_iwd_back
  SAY @987
  IF ~~ THEN DO ~SetGlobal("S9_NAJUB_WASAWAY","GLOBAL",0) SetGlobal("S9_NJUB_IWDMET","GLOBAL",1)~ GOTO njub_iwd_menu
END

IF ~Global("S9_IWD_VISIT","GLOBAL",1) Global("S9_NJUB_IWDMET","GLOBAL",0)~ THEN BEGIN njub_iwd_hello
  SAY @962
  IF ~PartyHasItem("DAGG10")~ THEN REPLY @963 DO ~SetGlobal("S9_NJUB_IWDMET","GLOBAL",1)~ GOTO njub_iwd_dagger
  IF ~!PartyHasItem("DAGG10")~ THEN REPLY @963 DO ~SetGlobal("S9_NJUB_IWDMET","GLOBAL",1)~ GOTO njub_iwd_home
  IF ~OR(2) GlobalGT("Hurganquest","GLOBAL",0) GlobalGT("ike","GLOBAL",0)~ THEN REPLY @964 DO ~SetGlobal("S9_NJUB_IWDMET","GLOBAL",1)~ GOTO njub_iwd_dt
  IF ~~ THEN REPLY @968 DO ~SetGlobal("S9_NJUB_IWDMET","GLOBAL",1)~ GOTO njub_iwd_help
  IF ~Global("Cult3Spawn","GLOBAL",1) !Dead("CultWizard2")~ THEN REPLY @970 DO ~SetGlobal("S9_NJUB_IWDMET","GLOBAL",1)~ GOTO njub_iwd_cult
  IF ~~ THEN REPLY @905 DO ~SetGlobal("S9_NJUB_IWDMET","GLOBAL",1)~ GOTO njub_bye
END

IF ~Global("S9_IWD_VISIT","GLOBAL",1) Global("S9_NJUB_IWDMET","GLOBAL",1)~ THEN BEGIN njub_iwd_menu
  SAY @986
  IF ~PartyHasItem("DAGG10")~ THEN REPLY @963 GOTO njub_iwd_dagger
  IF ~!PartyHasItem("DAGG10")~ THEN REPLY @963 GOTO njub_iwd_home
  IF ~OR(2) GlobalGT("Hurganquest","GLOBAL",0) GlobalGT("ike","GLOBAL",0)~ THEN REPLY @964 GOTO njub_iwd_dt
  IF ~~ THEN REPLY @968 GOTO njub_iwd_help
  IF ~Global("Cult3Spawn","GLOBAL",1) !Dead("CultWizard2")~ THEN REPLY @970 GOTO njub_iwd_cult
  IF ~~ THEN REPLY @905 GOTO njub_bye
END

IF ~~ THEN BEGIN njub_iwd_more
  SAY @915
  IF ~PartyHasItem("DAGG10")~ THEN REPLY @963 GOTO njub_iwd_dagger
  IF ~!PartyHasItem("DAGG10")~ THEN REPLY @963 GOTO njub_iwd_home
  IF ~OR(2) GlobalGT("Hurganquest","GLOBAL",0) GlobalGT("ike","GLOBAL",0)~ THEN REPLY @964 GOTO njub_iwd_dt
  IF ~~ THEN REPLY @968 GOTO njub_iwd_help
  IF ~Global("Cult3Spawn","GLOBAL",1) !Dead("CultWizard2")~ THEN REPLY @970 GOTO njub_iwd_cult
  IF ~~ THEN REPLY @905 GOTO njub_bye
END

// Home. Not with the Soultaker ("Take us home" goes here or to the send-off).
IF ~~ THEN BEGIN njub_iwd_dagger
  SAY @965
  IF ~~ THEN REPLY @966 GOTO njub_iwd_dagger2
  IF ~~ THEN REPLY @989 GOTO njub_iwd_more
END

IF ~~ THEN BEGIN njub_iwd_dagger2
  SAY @967
  IF ~~ THEN GOTO njub_iwd_more
END

IF ~~ THEN BEGIN njub_iwd_home
  SAY @974
  IF ~~ THEN DO ~SetGlobal("S9_IWD_VISIT","GLOBAL",0) SetWorldmap("WORLDMAP")
    ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GOHOME",TRUE)~ EXIT
END

IF ~~ THEN BEGIN njub_iwd_dt
  SAY @976
  IF ~~ THEN DO ~ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GODT",TRUE)~ EXIT
END

IF ~~ THEN BEGIN njub_iwd_help
  SAY @969
  IF ~~ THEN GOTO njub_iwd_more
END

// The cult's attack is on (its wizard has turned up and lives).
IF ~~ THEN BEGIN njub_iwd_cult
  SAY @971
  IF ~~ THEN REPLY @972 GOTO njub_iwd_cult2
  IF ~~ THEN REPLY @979 GOTO njub_iwd_out
  IF ~~ THEN REPLY @989 GOTO njub_iwd_more
END

IF ~~ THEN BEGIN njub_iwd_cult2
  SAY @973
  IF ~~ THEN GOTO njub_iwd_more
END

IF ~~ THEN BEGIN njub_iwd_out
  SAY @977
  IF ~PartyHasItem("DAGG10")~ THEN REPLY @963 GOTO njub_iwd_dagger
  IF ~!PartyHasItem("DAGG10")~ THEN REPLY @963 GOTO njub_iwd_home
  IF ~~ THEN REPLY @978 EXIT
END

// After a trip: the first time, and later times.
IF ~Global("S9_NAJUB_SENT","GLOBAL",1) Global("S9_NJUB_AFTER","LOCALS",0)~ THEN BEGIN njub_after
  SAY @940
  IF ~~ THEN REPLY @941 DO ~SetGlobal("S9_NJUB_AFTER","LOCALS",1)~ GOTO njub_trapped
  IF ~~ THEN REPLY @943 DO ~SetGlobal("S9_NJUB_AFTER","LOCALS",1)~ GOTO njub_offer
  IF ~~ THEN REPLY @905 DO ~SetGlobal("S9_NJUB_AFTER","LOCALS",1)~ GOTO njub_bye
END

IF ~Global("S9_NAJUB_SENT","GLOBAL",1) Global("S9_NJUB_AFTER","LOCALS",1)~ THEN BEGIN njub_after_again
  SAY @946
  IF ~~ THEN REPLY @943 GOTO njub_offer
  IF ~~ THEN REPLY @905 GOTO njub_bye
END

IF ~~ THEN BEGIN njub_trapped
  SAY @942
  IF ~~ THEN GOTO njub_again
END

IF ~~ THEN BEGIN njub_again
  SAY @944
  IF ~~ THEN REPLY @943 GOTO njub_offer
  IF ~~ THEN REPLY @905 GOTO njub_bye
END

// First meeting, and coming back to him before any trip.
IF ~NumTimesTalkedTo(0)~ THEN BEGIN njub_hello
  SAY @900
  IF ~~ THEN REPLY @901 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_familiar
  IF ~~ THEN REPLY @501 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_who
  IF ~~ THEN REPLY @903 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_why
  IF ~~ THEN REPLY @549 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_know
  IF ~Global("S9_NAJIM_MET","GLOBAL",1)~ THEN REPLY @908 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_djinni
  IF ~~ THEN REPLY @905 GOTO njub_bye
END

IF ~NumTimesTalkedToGT(0)~ THEN BEGIN njub_hello_again
  SAY @907
  IF ~~ THEN REPLY @901 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_familiar
  IF ~~ THEN REPLY @501 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_who
  IF ~~ THEN REPLY @903 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_why
  IF ~~ THEN REPLY @549 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_know
  IF ~Global("S9_NAJIM_MET","GLOBAL",1)~ THEN REPLY @908 DO ~SetGlobal("S9_NJUB_ASKED","LOCALS",1)~ GOTO njub_djinni
  IF ~Global("S9_NJUB_ASKED","LOCALS",1)~ THEN REPLY @904 GOTO njub_hint
  IF ~~ THEN REPLY @905 GOTO njub_bye
END

IF ~~ THEN BEGIN njub_more
  SAY @915
  IF ~~ THEN REPLY @901 GOTO njub_familiar
  IF ~~ THEN REPLY @501 GOTO njub_who
  IF ~~ THEN REPLY @903 GOTO njub_why
  IF ~~ THEN REPLY @549 GOTO njub_know
  IF ~Global("S9_NAJIM_MET","GLOBAL",1)~ THEN REPLY @908 GOTO njub_djinni
  IF ~~ THEN REPLY @904 GOTO njub_hint
  IF ~~ THEN REPLY @905 GOTO njub_bye
END

IF ~~ THEN BEGIN njub_familiar
  SAY @910
  IF ~~ THEN GOTO njub_familiar2
END

IF ~~ THEN BEGIN njub_familiar2
  SAY @917
  IF ~~ THEN GOTO njub_more
END

IF ~~ THEN BEGIN njub_who
  SAY @911
  IF ~~ THEN REPLY @912 GOTO njub_bigger
  IF ~~ THEN REPLY @901 GOTO njub_familiar
  IF ~~ THEN REPLY @903 GOTO njub_why
  IF ~~ THEN REPLY @904 GOTO njub_hint
  IF ~~ THEN REPLY @905 GOTO njub_bye
END

IF ~~ THEN BEGIN njub_bigger
  SAY @913
  IF ~~ THEN GOTO njub_more
END

IF ~~ THEN BEGIN njub_why
  SAY @914
  IF ~~ THEN GOTO njub_more
END

// "Do you know who I am?" Same answer as the Najim in the hub.
IF ~~ THEN BEGIN njub_know
  SAY @550
  IF ~~ THEN GOTO njub_more
END

// He is, and you both know it.
IF ~~ THEN BEGIN njub_djinni
  SAY @909
  IF ~~ THEN GOTO njub_djinni2
END

IF ~~ THEN BEGIN njub_djinni2
  SAY @947
  IF ~~ THEN GOTO njub_more
END

IF ~~ THEN BEGIN njub_hint
  SAY @916
  IF ~~ THEN GOTO njub_offer
END

// The offer, with its own questions.
IF ~~ THEN BEGIN njub_offer
  SAY @920
  IF ~~ THEN REPLY @921 GOTO njub_where
  IF ~~ THEN REPLY @923 GOTO njub_danger
  IF ~~ THEN REPLY @925 GOTO njub_return
  IF ~~ THEN REPLY @927 GOTO njub_go
  IF ~~ THEN REPLY @928 GOTO njub_wait
END

IF ~~ THEN BEGIN njub_offer_more
  SAY @930
  IF ~~ THEN REPLY @921 GOTO njub_where
  IF ~~ THEN REPLY @923 GOTO njub_danger
  IF ~~ THEN REPLY @925 GOTO njub_return
  IF ~~ THEN REPLY @927 GOTO njub_go
  IF ~~ THEN REPLY @928 GOTO njub_wait
END

IF ~~ THEN BEGIN njub_where
  SAY @922
  IF ~~ THEN GOTO njub_offer_more
END

IF ~~ THEN BEGIN njub_danger
  SAY @924
  IF ~~ THEN GOTO njub_offer_more
END

IF ~~ THEN BEGIN njub_return
  SAY @926
  IF ~~ THEN GOTO njub_offer_more
END

IF ~~ THEN BEGIN njub_wait
  SAY @929
  IF ~~ THEN EXIT
END

// The send-off. The party's places are stored first, so the portal can bring them
// back here. A party that has never met the held Najim gets his first meeting there,
// not his "You've returned!" (S9_NAJIM_BACK).
IF ~~ THEN BEGIN njub_go
  SAY @931
  IF ~Global("S9_NAJIM_MET","GLOBAL",1)~ THEN DO ~SetGlobal("S9_NAJUB_SENT","GLOBAL",1)
    SetGlobal("S9_GATE","GLOBAL",1) SetGlobal("S9_RETURN","GLOBAL",1)
    StorePartyLocations() ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GOUB",TRUE)~ EXIT
  IF ~Global("S9_NAJIM_MET","GLOBAL",0)~ THEN DO ~SetGlobal("S9_NAJUB_SENT","GLOBAL",1)
    SetGlobal("S9_GATE","GLOBAL",1) SetGlobal("S9_RETURN","GLOBAL",1) SetGlobal("S9_NAJIM_BACK","GLOBAL",1)
    StorePartyLocations() ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GOUB",TRUE)~ EXIT
END

IF ~~ THEN BEGIN njub_bye
  SAY @906
  IF ~~ THEN EXIT
END
