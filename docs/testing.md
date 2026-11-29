# Testing

Nothing here has been run in a real game yet. Milestone 2 was test-installed with WeiDU
246 into a scratch folder holding copies of EET's own files (the Friendly Arm Inn
areas, CAMPAIGN.2DA and the start files, every IDS and 2DA, ELMIND.CRE, BPORTAL1.CRE),
so every script and dialogue compiled against the real IDS files. It installed
cleanly with and without the IWD campaigns present.

Before testing weather or fog:

- Turn weather on in the game's graphics options, and turn fog on. A7's Hidden
  Gameplay Options adds an "Enable Fog" switch.
- Use a save that has never visited `S9YARD`, `S9HUB1`, `S9HUB2` or `S9HUB3`. A save keeps its own
  copy of every area it has visited, so after a reinstall an old save still shows the
  old version.
- Start the opening by going to the yard (`C:MoveToArea("S9YARD")`), not with
  `C:StartCutScene("S9CUT01")`. The cutscene moves the party with JumpToPoint, so it
  plays in whatever area you are in: started in Candlekeep, the weather and the walk
  happen in Candlekeep.

## Milestone 1: the inn and the opening

1. Install component 0 on a BG2EE + EET game.
2. The install log prints the points it read from the Friendly Arm Inn, for example
   `inn door at [x.y], outside [x.y], inside [x.y]`. Note them.
3. Start or load any game, open the console (enable `Debug Mode=1` in `Baldur.lua`,
   then Ctrl+Space) and run:

   ```
   C:MoveToArea("S9YARD")
   ```

   Arriving in the yard plays the opening cutscene once. To watch it again, run
   `C:Eval('SetGlobal("S9_OPENING_STARTED","GLOBAL",0)')` and move to the yard again.

4. Check:
   - [ ] The yard is dark and foggy.
   - [ ] The party is placed just outside the inn door, with the camera on Player1.
   - [ ] The narration line shows, the party takes a few steps toward the door, and the screen fades.
   - [ ] The party ends up inside `S9HUB1` with no original inn characters.
   - [ ] The stairs go to `S9HUB2` and back.
   - [ ] Clicking the front door shows the mist message and does not leave.
   - [ ] The inn's containers are empty on all three floors.
   - [ ] Each floor's map is fully revealed on arrival.
   - [ ] The stairs go ground floor -> upper -> top and back, never to the real
         Friendly Arm Inn.

Things most likely to need fixing:

- The fog: the yard relies on its own fog chance and its `fogarea.2da` row. Do not use
  `DayNight()` or `Weather()` for the look: `DayNight()` moves the game clock forward
  (fatigue, night in the next area) and `Weather()` is global (the fog follows the party).
- The area names. `S9_BG1_AREA` assumes EET renamed `AR2300`/`AR2301`/`AR2302` to
  `BG2300`/`BG2301`/`BG2302`. If the install fails to find them, look up the Friendly Arm
  Inn's names in Near Infinity.
- The start point: the party starts at the yard entrance the inn's front exit uses and
  walks at most 60 pixels toward the door. If it starts in the wrong place, send the
  `Adventure Hub: inn door at ...` line from `setup-adventurehub.debug`.

## Milestone 2: Elminster and the portal

The install log prints the destinations, for example
`Adventure Hub: Candlekeep BG2600 (True()), Easthaven ID1006 (True()), Targos IW1000 (True()).`
`False()` means that area is not in the game, and Elminster will not offer it.

1. Go to the yard as above and let the opening play, or `C:MoveToArea("S9HUB1")`.
2. Check:
   - [ ] Elminster stands where Nessie used to, on the ground floor, and moves like a
         living creature (BG2's ELMIND is a petrified statue; the copy clears that).
   - [ ] Talking to him: the greeting, "Who are you?" and "Where is this place?" lead to his
         offer, and only installed destinations are listed.
   - [ ] Choosing one opens a portal at [812.557], with its own look per destination
         (`S9PORT1` Candlekeep, `S9PORT2` Easthaven, `S9PORT3` Targos). To compare other
         looks, point at the floor and type `C:CreateCreature("BPORTAL2")` (or
         `BPORTAL1`, `OHDPORTL`, `OHRSGATE`, `PORTAL`); set them in `hub/people.tpa`.
   - [ ] With two or more in the party, everyone goes through, not just Player1.
   - [ ] Talking to Elminster again offers "somewhere else", which closes the portal and
         lets you choose again; the new portal leads to the new choice.
   - [ ] Clicking the portal shows what lies beyond; "Step through" fades out and the
         party arrives, view centered, at the right place: outside Winthrop's inn,
         inside the Winter's Cradle, or in Targos. It is daytime if it was day before,
         nobody is fatigued, no fog follows, and the inn's music does not follow.
3. After arriving, open the world map and check it belongs to that story.
   - [ ] Candlekeep: does the BG1 prologue start (Gorion, Imoen, Candlekeep Revisited's
         opening), or does it need a nudge?
   - [ ] Easthaven / Targos: does IWD_EET_End's arrival script in `ID0000` / `IW0000` run
         as it does for a new IWD game?

Things most likely to need fixing:

- What each campaign sets up for a new game. The portal switches campaign and moves the
  party, but a new game also runs start-of-game setup that arriving by portal may skip.
  Note anything missing at each start.
- The party's XP is left as it is for now (the IWD starts expect 1,000 and 2,500 XP).
  The XP rules for each path come later.

## Still to build: the campaign entry

A new campaign on EET needs more than a `CAMPAIGN.2DA` row. The new-game screen is
driven by EET's Lua campaign table, so the mod must also add a campaign record there
(title, description, logo and icon frames), a start-area 2DA for its own start point,
and the art for its button. Research notes:
https://www.gibberlings3.net/forums/topic/28824-adding-new-campaigns/
