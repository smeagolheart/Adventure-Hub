// The portal Elminster opens. Talking to it asks where to go; choosing shows the view
// through it, and "Step through" takes the party there. Talk to it again to choose again.
// %id1_ok% etc. are True() or False() at install, depending on which areas exist.
//
// Stepping through is done by the portal itself: fade out, end cutscene mode, have
// M_S9HUB.lua move each party member (S9_Go, with the destination
// as a plain number: the engine compiles these actions when they run and drops
// braces), and fade back in as they go. Cutscene mode ends first because once the
// party has left, the empty inn may stop running the portal's actions.
// S9_DEPARTED records the last destination (1, 2, 3, or 4 for Amn).
// No MoveToCampaign: it moves the party to the campaign's own start by itself.
// Weather(NOWEATHER) clears weather carried over from the hub (weather is global).
// For Icewind Dale we set what IWD_EET_Integration sets for a new start
// (ID0000.BCS, IW0000.BCS) and what its arrival cutscenes do (IDTO1006, IWTO1000).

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
  IF ~!%cr_opening%~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",1)
    StartCutSceneMode() FadeToColor([20.0],0) Wait(1)
    Weather(NOWEATHER)
    EndCutSceneMode()
    EEex_LuaAction("S9_Go(1)")
    FadeFromColor([20.0],0)~ EXIT
  // Candlekeep Revisited's opening still to come: it fades in itself.
  IF ~%cr_opening%~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",1)
    StartCutSceneMode() FadeToColor([20.0],0) Wait(1)
    Weather(NOWEATHER)
    EndCutSceneMode()
    EEex_LuaAction("S9_Go(1)")~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END

IF ~~ THEN BEGIN s9_easthaven
  SAY @601
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",2)
    StartCutSceneMode() FadeToColor([20.0],0) Wait(1)
    Weather(NOWEATHER)
    SetGlobal("PARTY_IN_ICEWIND_DALE","GLOBAL",1)
    SetGlobal("IWD_CHAPTER","GLOBAL",-1)
    SetGlobal("Iwd1WorldDays","GLOBAL",0)
    SetGlobal("Iwd1CheckWorldDays","GLOBAL",0)
    SetMasterArea("ID1000")
    RevealAreaOnMap("ID1000")
    EndCutSceneMode()
    EEex_LuaAction("S9_Go(2)")
    FadeFromColor([20.0],0)~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END

IF ~~ THEN BEGIN s9_targos
  SAY @602
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",3)
    StartCutSceneMode() FadeToColor([20.0],0) Wait(1)
    Weather(NOWEATHER)
    SetGlobal("PARTY_IN_ICEWIND_DALE","GLOBAL",1)
    SetGlobal("IWD_CHAPTER","GLOBAL",-1)
    SetGlobal("Iwd1WorldDays","GLOBAL",0)
    SetGlobal("Iwd1CheckWorldDays","GLOBAL",0)
    SetMasterArea("IW1000")
    EndCutSceneMode()
    EEex_LuaAction("S9_Go(3)")
    FadeFromColor([20.0],0)~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END

// Shadows of Amn, the way EET goes there from the end of BG1 without SoD: the farewell
// talks set these two globals and start C#EBG122 (see people.tpa). The party is raised
// to SoA's starting XP first (S9_RaiseXP). EET's scripts move the party, fade and play
// the movie; Irenicus takes the gear, as in any SoA start.
IF ~~ THEN BEGIN s9_amn
  SAY @607
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",4)
    StartCutSceneMode() FadeToColor([20.0],0) Wait(1)
    Weather(NOWEATHER)
    EEex_LuaAction("S9_RaiseXP(%bg2_xp%)")
    SetGlobal("ENDOFBG1","GLOBAL",1)
    SetGlobal("C#EBG1_DirectBG2Transition","GLOBAL",1)
    ClearAllActions()
    StartCutSceneEx("c#ebg122",TRUE)~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END
