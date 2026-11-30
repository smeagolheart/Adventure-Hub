// Najim in Kuldahar (S9NAJKU): Najim himself, in human form, outside Hjollder's hut.
// He doesn't know the party, though they look familiar; he sends people places, and
// feels he should send them. He sends an Icewind Dale party to Ulgoth's Beard: a
// quiet house there (S9GOKU.baf), with the sea charts Mendas wants ("misc1c", once, if
// the party hasn't already handed them over), so Werewolf Island doesn't need
// Baldur's Gate. He comes along "in his own way" and waits in the village's tavern
// (S9NAJUB.d, the S9_IWD_VISIT states), which sends them home again.
// No gate, but a warning below Hjollder's own bar for Heart of Winter (Player1 at
// 36000 XP).
// Everything about him is kept in GLOBAL variables: he is removed while Kuldahar is
// under attack and created again afterwards (S9ID2100.baf), which resets anything
// kept on the creature itself.
//   S9_NAJKU_MET, S9_NAJKU_ASKED (the offer shows once the party has asked anything),
//   S9_NAJKU_SENT, S9_NAJKU_WASAWAY (greet after the attack), S9_NAJKU_ATTACKSEEN,
//   S9_NAJKU_TRIPBACK (greet after a trip, set by S9GOHOME.baf), S9_CHARTS_GIVEN.
// Sending the party: S9_IWD_VISIT 1, SoD's world map (BGMAP, which has neither
// Ulgoth's Beard nor Durlag's Tower, so the world map is off for the visit), and
// StorePartyLocations() for the way home.

BEGIN S9NAJKU

// Back after the attack, once.
IF ~Global("S9_NAJKU_WASAWAY","GLOBAL",1)~ THEN BEGIN nk_after_attack
  SAY @956
  IF ~~ THEN DO ~SetGlobal("S9_NAJKU_WASAWAY","GLOBAL",0) SetGlobal("S9_NAJKU_ATTACKSEEN","GLOBAL",1) SetGlobal("S9_NAJKU_MET","GLOBAL",1)~ GOTO nk_more
END

// Back from a trip, once.
IF ~Global("S9_NAJKU_TRIPBACK","GLOBAL",1)~ THEN BEGIN nk_after_trip
  SAY @961
  IF ~~ THEN DO ~SetGlobal("S9_NAJKU_TRIPBACK","GLOBAL",0)~ GOTO nk_more
END

// First meeting.
IF ~Global("S9_NAJKU_MET","GLOBAL",0)~ THEN BEGIN nk_hello
  SAY @950
  IF ~~ THEN REPLY @901 DO ~SetGlobal("S9_NAJKU_MET","GLOBAL",1) SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_familiar
  IF ~~ THEN REPLY @501 DO ~SetGlobal("S9_NAJKU_MET","GLOBAL",1) SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_who
  IF ~~ THEN REPLY @951 DO ~SetGlobal("S9_NAJKU_MET","GLOBAL",1) SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_why
  IF ~~ THEN REPLY @549 DO ~SetGlobal("S9_NAJKU_MET","GLOBAL",1) SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_know
  IF ~Global("S9_NAJIM_MET","GLOBAL",1)~ THEN REPLY @908 DO ~SetGlobal("S9_NAJKU_MET","GLOBAL",1) SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_djinni
  IF ~Global("S9_NAJKU_ATTACKSEEN","GLOBAL",1)~ THEN REPLY @957 DO ~SetGlobal("S9_NAJKU_MET","GLOBAL",1) SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_attack
  IF ~Global("S9_NAJKU_ASKED","GLOBAL",1) Global("S9_NAJKU_SENT","GLOBAL",0)~ THEN REPLY @904 DO ~SetGlobal("S9_NAJKU_MET","GLOBAL",1) SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_hint
  IF ~Global("S9_NAJKU_SENT","GLOBAL",1)~ THEN REPLY @943 DO ~SetGlobal("S9_NAJKU_MET","GLOBAL",1) SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_offer_pick
  IF ~~ THEN REPLY @905 DO ~SetGlobal("S9_NAJKU_MET","GLOBAL",1)~ GOTO nk_bye
END

IF ~Global("S9_NAJKU_MET","GLOBAL",1)~ THEN BEGIN nk_hello_again
  SAY @988
  IF ~~ THEN REPLY @901 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_familiar
  IF ~~ THEN REPLY @501 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_who
  IF ~~ THEN REPLY @951 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_why
  IF ~~ THEN REPLY @549 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_know
  IF ~Global("S9_NAJIM_MET","GLOBAL",1)~ THEN REPLY @908 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_djinni
  IF ~Global("S9_NAJKU_ATTACKSEEN","GLOBAL",1)~ THEN REPLY @957 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_attack
  IF ~Global("S9_NAJKU_ASKED","GLOBAL",1) Global("S9_NAJKU_SENT","GLOBAL",0)~ THEN REPLY @904 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_hint
  IF ~Global("S9_NAJKU_SENT","GLOBAL",1)~ THEN REPLY @943 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_offer_pick
  IF ~~ THEN REPLY @905 GOTO nk_bye
END

IF ~~ THEN BEGIN nk_more
  SAY @915
  IF ~~ THEN REPLY @901 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_familiar
  IF ~~ THEN REPLY @501 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_who
  IF ~~ THEN REPLY @951 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_why
  IF ~~ THEN REPLY @549 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_know
  IF ~Global("S9_NAJIM_MET","GLOBAL",1)~ THEN REPLY @908 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_djinni
  IF ~Global("S9_NAJKU_ATTACKSEEN","GLOBAL",1)~ THEN REPLY @957 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_attack
  IF ~Global("S9_NAJKU_ASKED","GLOBAL",1) Global("S9_NAJKU_SENT","GLOBAL",0)~ THEN REPLY @904 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_hint
  IF ~Global("S9_NAJKU_SENT","GLOBAL",1)~ THEN REPLY @943 DO ~SetGlobal("S9_NAJKU_ASKED","GLOBAL",1)~ GOTO nk_offer_pick
  IF ~~ THEN REPLY @905 GOTO nk_bye
END

IF ~~ THEN BEGIN nk_familiar
  SAY @910
  IF ~~ THEN GOTO nk_familiar2
END

IF ~~ THEN BEGIN nk_familiar2
  SAY @917
  IF ~~ THEN GOTO nk_more
END

IF ~~ THEN BEGIN nk_who
  SAY @911
  IF ~~ THEN REPLY @912 GOTO nk_bigger
  IF ~~ THEN REPLY @989 GOTO nk_more
END

IF ~~ THEN BEGIN nk_bigger
  SAY @913
  IF ~~ THEN GOTO nk_more
END

IF ~~ THEN BEGIN nk_why
  SAY @952
  IF ~~ THEN GOTO nk_more
END

IF ~~ THEN BEGIN nk_know
  SAY @550
  IF ~~ THEN GOTO nk_more
END

// For a party that knows him from the hub. He is, and you both know it.
IF ~~ THEN BEGIN nk_djinni
  SAY @909
  IF ~~ THEN GOTO nk_djinni2
END

IF ~~ THEN BEGIN nk_djinni2
  SAY @947
  IF ~~ THEN GOTO nk_more
END

// Where he was during the attack. He keeps out of other people's fights.
IF ~~ THEN BEGIN nk_attack
  SAY @958
  IF ~~ THEN REPLY @959 GOTO nk_saved
  IF ~~ THEN REPLY @989 GOTO nk_more
END

IF ~~ THEN BEGIN nk_saved
  SAY @960
  IF ~~ THEN GOTO nk_more
END

IF ~~ THEN BEGIN nk_hint
  SAY @916
  IF ~~ THEN GOTO nk_offer_pick
END

// The offer, with a warning first for a party below Hjollder's bar.
IF ~~ THEN BEGIN nk_offer_pick
  SAY @920
  IF ~XPLT(Player1,36000)~ THEN GOTO nk_warn
  IF ~!XPLT(Player1,36000)~ THEN GOTO nk_offer_more
END

IF ~~ THEN BEGIN nk_warn
  SAY @953
  IF ~~ THEN REPLY @921 GOTO nk_where
  IF ~~ THEN REPLY @923 GOTO nk_danger
  IF ~~ THEN REPLY @925 GOTO nk_return
  IF ~Global("S9_CHARTS_GIVEN","GLOBAL",0) !PartyHasItem("misc1c") !Global("TalkedToMendas","GLOBAL",3)~ THEN REPLY @927 GOTO nk_charts
  IF ~OR(3) !Global("S9_CHARTS_GIVEN","GLOBAL",0) PartyHasItem("misc1c") Global("TalkedToMendas","GLOBAL",3)~ THEN REPLY @927 GOTO nk_go
  IF ~~ THEN REPLY @928 GOTO nk_wait
END

IF ~~ THEN BEGIN nk_offer_more
  SAY @930
  IF ~~ THEN REPLY @921 GOTO nk_where
  IF ~~ THEN REPLY @923 GOTO nk_danger
  IF ~~ THEN REPLY @925 GOTO nk_return
  IF ~Global("S9_CHARTS_GIVEN","GLOBAL",0) !PartyHasItem("misc1c") !Global("TalkedToMendas","GLOBAL",3)~ THEN REPLY @927 GOTO nk_charts
  IF ~OR(3) !Global("S9_CHARTS_GIVEN","GLOBAL",0) PartyHasItem("misc1c") Global("TalkedToMendas","GLOBAL",3)~ THEN REPLY @927 GOTO nk_go
  IF ~~ THEN REPLY @928 GOTO nk_wait
END

IF ~~ THEN BEGIN nk_where
  SAY @922
  IF ~~ THEN GOTO nk_offer_more
END

IF ~~ THEN BEGIN nk_danger
  SAY @924
  IF ~~ THEN GOTO nk_offer_more
END

IF ~~ THEN BEGIN nk_return
  SAY @926
  IF ~~ THEN GOTO nk_offer_more
END

IF ~~ THEN BEGIN nk_wait
  SAY @929
  IF ~~ THEN EXIT
END

// The sea charts, once.
IF ~~ THEN BEGIN nk_charts
  SAY @954
  IF ~~ THEN DO ~SetGlobal("S9_CHARTS_GIVEN","GLOBAL",1) GiveItemCreate("misc1c",Player1,1,0,0)~ GOTO nk_go
END

// The send-off.
IF ~~ THEN BEGIN nk_go
  SAY @955
  IF ~~ THEN DO ~SetGlobal("S9_NAJKU_SENT","GLOBAL",1) SetGlobal("S9_IWD_VISIT","GLOBAL",1) SetWorldmap("BGMAP")
    StorePartyLocations() ClearAllActions() StartCutSceneMode() StartCutSceneEx("S9GOKU",TRUE)~ EXIT
END

IF ~~ THEN BEGIN nk_bye
  SAY @906
  IF ~~ THEN EXIT
END
