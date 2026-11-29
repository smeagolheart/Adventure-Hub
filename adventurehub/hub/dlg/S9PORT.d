// The portal Elminster opens. Talking to it asks where to go; choosing shows the view
// through it, and "Step through" takes the party there. Talk to it again to choose again.
// %id1_ok% etc. are True() or False() at install, depending on which areas exist.
//
// Stepping through is done by the portal itself, here, not by a cutscene run on
// Player1: the portal fades out, ends cutscene mode, and has M_S9HUB.lua queue the
// move on each party member (first clearing anything left in their action lists).
// Queuing after EndCutSceneMode matters: ending cutscene mode drops what is queued
// on party members. S9_DEPARTED records the last destination (1, 2 or 3).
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
  IF ~~ THEN REPLY @604 EXIT
END

IF ~~ THEN BEGIN s9_candlekeep
  SAY @600
  IF ~~ THEN REPLY @603 DO ~SetGlobal("S9_DEPARTED","GLOBAL",1)
    StartCutSceneMode() FadeToColor([20.0],0) Wait(1)
    Weather(NOWEATHER)
    EndCutSceneMode()
    EEex_LuaAction("S9_MoveParty('%bg1_area%',%bg1_pts%,1)")~ EXIT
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
    EEex_LuaAction("S9_MoveParty('%id1_area%',%id1_pts%,1)")~ EXIT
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
    EEex_LuaAction("S9_MoveParty('%id2_area%',%id2_pts%,1)")~ EXIT
  IF ~~ THEN REPLY @604 EXIT
END
