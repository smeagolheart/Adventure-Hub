# Testing

Nothing here has been run in a real game yet. Milestone 2 was test-installed with WeiDU
246 into a scratch folder holding copies of EET's own files (the Friendly Arm Inn
areas, CAMPAIGN.2DA and the start files, every IDS and 2DA, OHBNAJIM.CRE, BPORTAL1.CRE, 7F39.INI),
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
   - [ ] The party starts in the courtyard below the inn's walkway, facing right, and
         walks in from the left straight away, with the narration over Player1's head.
   - [ ] At the foot of the walkway Player1 stops, looks back left, then leads everyone
         up to the door; nobody gets stuck. The whole walk stays on screen.
   - [ ] The screen fades, and the whole party ends up inside `S9HUB1`, view centered,
         with no original inn characters.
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
- The opening's route: its points are set in `hub/baf/S9CUT01.baf` (checked against the
  yard's search map). If someone gets stuck, note where.

## The new game

1. Start a new Baldur's Gate game and make a character.
   - [ ] After BG1's intro movie, the game starts in the hub's yard, at night, and the
         mist speaks (@800): "Follow the lamps" or "Keep to the road".
   - [ ] Follow the lamps: the opening plays and the party ends up in the inn.
   - [ ] Keep to the road: the party arrives in Candlekeep where BG1 normally starts
         (with Candlekeep Revisited's start, if installed), and BG1 carries on as usual.
   - [ ] The install log line `Adventure Hub: Candlekeep ...` shows BG1's original start.

## Milestone 2: Najim and the portal

The install log prints the destinations, for example
`Adventure Hub: Candlekeep BG2600 (True()), Easthaven ID1006 (True()), Targos IW1000 (True()).`
`False()` means that area is not in the game, and the portal will not offer it.

1. Go to the yard as above and let the opening play, or `C:MoveToArea("S9HUB1")`.
2. Check:
   - [ ] Najim stands where Nessie used to on the Friendly Arm's ground floor, or by
         the back wall of the Black Pits II tavern ([641.313]), and moves normally.
   - [ ] Clicking or talking to the portal makes no sound.
   - [ ] Black Pits II tavern: the way out (around [1059.738]) shows the mist's words.
   - [ ] Talking to him: the greeting, "Who are you?" and "Where is this place?" lead to his
         offer to open a portal. "Open it" opens one at [812.557].
   - [ ] Talking to the portal asks where to go, listing only installed destinations.
         Each choice shows the view through it, with "Step through" and "Not yet";
         talking to it again starts over.
   - [ ] "Step through" fades out and the whole party arrives, view centered, at the
         right place: outside Winthrop's inn, inside the Winter's Cradle, or in Targos.
         It is daytime if it was day before, nobody is fatigued, no fog follows, and the
         inn's music does not follow.
   - [ ] The opening's move into the inn takes no longer than the portal's (no long
         black screen), solo and with a party.
   - [ ] Each trip lands once, where it should: no hop on to another destination
         afterwards. Test from a new character, not a save made during earlier tests.
3. After arriving, open the world map and check it belongs to that story.
   - [ ] Candlekeep: does the BG1 prologue start (Gorion, Imoen, Candlekeep Revisited's
         opening), or does it need a nudge?
   - [ ] Amn: the party reaches at least 89000 XP (level-ups waiting), EET's transition
         plays (SoA intro movie) and the party wakes in Irenicus' dungeon (AR0602).
         Check the world map, the journal, and that Imoen and the others are where SoA
         expects them.
   - [ ] Easthaven / Targos: does the start play as it does for a new IWD game (intro,
         chapter text)? The portal skips the integration's launcher areas (`ID0000`,
         `IW0000`).

Things most likely to need fixing:

- Each trip is a cutscene: `S9GO0` the inn, `S9GO1` Candlekeep, `S9GO2` Easthaven,
  `S9GO3` Targos. Player1 sends the others with `ActionOverride(PlayerN,
  LeaveAreaLUA(...))` and then leaves itself. If anyone is left behind, note who and
  from where.
- What each story sets up for a new game. The portal only moves the party (it does not
  switch campaigns), and a new game also runs start-of-game setup that arriving by portal
  may skip.
  Note anything missing at each start.
- The party's XP is left as it is for now (the IWD starts expect 1,000 and 2,500 XP).
  The XP rules for each path come later.

## Still to build: the campaign entry

A new campaign on EET needs more than a `CAMPAIGN.2DA` row. The new-game screen is
driven by EET's Lua campaign table, so the mod must also add a campaign record there
(title, description, logo and icon frames), a start-area 2DA for its own start point,
and the art for its button. Research notes:
https://www.gibberlings3.net/forums/topic/28824-adding-new-campaigns/

## Component 2: the Nameless One

Install NamelessOneAnim (both components) first, then the tavern (0 or 1), then
component 2. The install log prints where he stands.

- [ ] He is in the tavern on the first visit: across the room from Najim
      (Black Pits II tavern [1060.560]; Friendly Arm, where Surrey stood).
- [ ] Najim offers "Who's that over there?" (from the greeting, both questions, and
      once the portal is open), and only with component 2 installed.
- [ ] His own dialogue and his get-back-up script work as in NamelessOneAnim.

