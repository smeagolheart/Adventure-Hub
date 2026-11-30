# Testing

Nothing here has been run in a real game yet. Milestone 2 was test-installed with WeiDU
246 into a scratch folder holding copies of EET's own files (the Friendly Arm Inn's
yard, the Black Pits II tavern OH8000, CAMPAIGN.2DA and the start files, every IDS
and 2DA, OHBNAJIM.CRE, BPORTAL1.CRE, 7F39.INI, NOOBER.CRE),
so every script and dialogue compiled against the real IDS files. It installed
cleanly with and without the IWD campaigns present.

Before testing weather or fog:

- Turn weather on in the game's graphics options, and turn fog on. A7's Hidden
  Gameplay Options adds an "Enable Fog" switch.
- Use a save that has never visited `S9YARD` or `S9HUB1`. A save keeps its own
  copy of every area it has visited, so after a reinstall an old save still shows the
  old version.
- Start the opening by going to the yard (`C:MoveToArea("S9YARD")`), not with
  `C:StartCutScene("S9CUT01")`. The cutscene moves the party with JumpToPoint, so it
  plays in whatever area you are in: started in Candlekeep, the weather and the walk
  happen in Candlekeep.

## Milestone 1: the inn and the opening

1. Install component 0 on an EET game.
2. The install log prints where the party lands inside and where Najim and the
   portal stand, for example `inside [697.458], Najim [641.313], portal [717.308]`.
3. Start or load any game, open the console (enable `Debug Mode=1` in `Baldur.lua`,
   then Ctrl+Space) and run:

   ```
   C:MoveToArea("S9YARD")
   ```

   Arriving in the yard plays the opening cutscene once. To watch it again, run
   `C:Eval('SetGlobal("S9_OPENING_STARTED","GLOBAL",0)')` and move to the yard again.

4. Check:
   - [ ] The yard is dark and foggy.
   - [ ] The party starts in the middle of the meadow ([950.820]), facing right, and
         walks east straight away, with the narration over Player1's head.
   - [ ] A little way along Player1 stops, looks back left, then leads everyone on
         toward the warm glow behind the trees; nobody gets stuck. The night is dark
         but readable.
   - [ ] The screen fades, and the whole party ends up inside the tavern (`S9HUB1`),
         view centered, with none of Black Pits II's own characters.
   - [ ] The tavern's way out shows the mist message and does not leave.
   - [ ] The tavern's map is fully revealed on arrival.

Things most likely to need fixing:

- The fog: the yard relies on its own fog chance and its `fogarea.2da` row. Do not use
  `DayNight()` or `Weather()` for the look: `DayNight()` moves the game clock forward
  (fatigue, night in the next area) and `Weather()` is global (the fog follows the party).
- The yard's name. `S9_BG1_AREA` assumes EET renamed `AR2300` to `BG2300`. If the
  install fails to find it, look up the Friendly Arm Inn's exterior in Near Infinity.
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

Install component 0 (the portal then offers Candlekeep and Amn), then the Icewind
Dale door components (11 Easthaven, 12 Targos). A door whose mod is missing is
skipped by the installer. Try 12 without 11 too: the portal should offer Targos and
not Easthaven.
Each install prints what the portal now offers, for example
`Adventure Hub: the portal offers Candlekeep True(), Easthaven False(), ...`.
Uninstalling a door (WeiDU's `--force-uninstall`) takes it off the portal again.

1. Go to the yard as above and let the opening play, or `C:MoveToArea("S9HUB1")`.
2. Check:
   - [ ] The party comes in by the door ([998.724]); Najim stands in the middle of the
         room ([764.511]) and moves normally; the portal opens at [840.450].
   - [ ] Clicking or talking to the portal makes no sound.
   - [ ] The tavern's way out (around [1059.738]) shows the mist's words.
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

## Coming back: Najim in Ulgoth's Beard

Najim, in human form, sits in Ulgoth's Beard's tavern (BG1001, [610.560]) from the
first visit. The lines aren't recorded yet.

- [ ] Najim is there, as a human mage, and nobody comments on him.
- [ ] First talk: the four questions; "You keep looking at me like you want to say
      something" shows only after one of them. The offer has its own three questions,
      "Do it" and "Not now".
- [ ] "Do it": time stops for a few seconds, he casts on each party member, the screen
      fades, and the whole party lands by the hub's door, each with Dimension Door's
      flash. If the trip stalls while time is stopped, note it (S9TSTOP's time stop
      would have to go and keep only its look).
- [ ] In the tavern, Najim (if met at the start) says "You've returned!" once, then the
      return list. "You sent me here!" leads to "I must have my reasons."
      A party that kept to the road at the start gets his first meeting instead, with
      "You sent me here!" among the replies.
- [ ] The Nameless One (component 1): "You again. Or someone very like you." once; the
      adventures question gets "No.", then "Not even a little?" gets the punch line.
- [ ] The portal now shows "restless" and offers only Amn and "Back where I came from"
      (no level-1 doors). If it was never opened, Najim's "What now?" opens it.
- [ ] "Back where I came from": the party lands back in Ulgoth's Beard's tavern, each
      where they stood, with the flash.
- [ ] Najim in Ulgoth's Beard then says "Back already?", and can send you again.

## Component 21: the crossing from Icewind Dale

Install 0, 11 and 21. Start in Easthaven, play (or console) your way to Kuldahar.
All the new lines are unrecorded drafts.

Kuldahar
- [ ] Najim (human mage) stands outside Hjollder's hut ([2840.1400]).
- [ ] First talk: the questions; "You keep looking at me..." after one of them. With
      Player1 under 36000 XP, the offer starts with "You look a little green...".
- [ ] "Do it": he hands over the sea charts first (only if the party doesn't have them
      and hasn't given them to Mendas), then "I'll meet you at the tavern. Hold still."
      Time stops, the flashes, and the party lands inside the locked, empty house in
      Ulgoth's Beard (BG1007).

The world map (an Icewind Dale party's visit)
- [ ] The world map button says the map is disabled, in the village and at Durlag's.
- [ ] Walking to the edge of the map is blocked too: no travel cursor, or nothing
      happens on click. Try Ulgoth's Beard's right side and Durlag's top-left corner.
      (If the edges still work, the switch alone isn't enough.)
- [ ] Shandalar's Ice Island trip, Mendas' boat to Werewolf Island, and Najim's
      Durlag's portals all go and come back without the world map.

Ulgoth's Beard
- [ ] Walking out of the house works (its street door is locked from outside only).
- [ ] Najim in the tavern greets you as the one who came along ("There you are..."),
      not "Hello, stranger".
- [ ] Mendas takes the charts and hires the boat; Shandalar sends you to Ice Island.
- [ ] "Send us to Durlag's Tower" shows only after Hurgan or Ike has told you of it.
- [ ] At the tower, Najim waits by the door. "Still at it?" before the end; "Done?"
      once the Demon Knight is dead or you carry the Soultaker.
- [ ] Back with the Soultaker: you land in the house and he leaves ("something I need
      to do first"). Stepping out starts the cult's attack. He is not in the tavern
      until the cult's wizard is dead (or a day later); then "Sorry about earlier."
- [ ] While the cult is about, "There are cultists in the village. Can you help?" gets
      his refusal; "Then get us out of here" gets his warning.
- [ ] "Take us home" carrying the Soultaker: "Not with that dagger." Try it with the
      dagger inside a bag of holding too: if he doesn't notice it there, it would slip
      through.

Home
- [ ] "Take us home": the party lands back in Kuldahar where it stood, and the world map
      works again, as before the trip. Najim there: "Back already? Good. I've only just
      got back myself."
- [ ] Rest in Ulgoth's Beard during the trip first, then go home: still lands in Kuldahar.
- [ ] Kuldahar's attack (after Yxunomei): Najim is gone while it's on, back once it's
      over, with "You're alive. Good. I was... elsewhere." and "Where were you when the
      town was attacked?" from then on.
- [ ] A BG1 party (started in Candlekeep) in Ulgoth's Beard travels as normal, and its
      Najim there is the stranger.

## Component 22: the crossroads door to Dragon's Eye

Needs IWD_EET_Integration's component 160. Install 0, 21 (optional), 22. With a BG1
party, go to Ulgoth's Beard and let Najim send you to the hub.

- [ ] The portal ("restless") offers Dragon's Eye, Amn and "Back where I came from".
      Dragon's Eye isn't offered to a party that has been to Easthaven.
- [ ] Its view: "Through it you see what appears to be a dragon's eye." Step through:
      the party arrives at Dragon's Eye's entrance (ID4001).
- [ ] The world map is off, and both of the cave's ways out (west side) do nothing.
- [ ] Najim waits by the entrance: "There you are..."; after Yxunomei, "Are you ready
      to go?"
- [ ] The Heartstone Gem (HEARTGM, from Yxunomei) comes home with the party. Later,
      check that it survives the move to Amn: IWD_EET_Integration's SoA chain needs it
      (Gaelan Bayle takes it instead of his fee, once it's woken in the Severed Hand).
- [ ] IWD_EET_Integration's level skipping works as his version does.
- [ ] "Take us back to Ulgoth's Beard": time stop, flashes, and the party is back in
      the village tavern where it stood; the world map works again.
- [ ] Afterwards the portal no longer offers Dragon's Eye.
- [ ] Later, in SoA, his way into Dragon's Eye from de'Arnise Keep still works.

## Still to build: the campaign entry

A new campaign on EET needs more than a `CAMPAIGN.2DA` row. The new-game screen is
driven by EET's Lua campaign table, so the mod must also add a campaign record there
(title, description, logo and icon frames), a start-area 2DA for its own start point,
and the art for its button. Research notes:
https://www.gibberlings3.net/forums/topic/28824-adding-new-campaigns/

## Component 1: the Nameless One

Install the tavern (component 0), then component 1. The install log prints his
animation number.

- [ ] He is in the tavern on the first visit, across the room from Najim ([1060.560]),
      and looks and walks like himself (PST sprites, animation `S9_NAMELESS_ONE`).
- [ ] Najim offers "Who's that over there?" (from the greeting, both questions, and
      once the portal is open), and only with component 1 installed.
- [ ] His dialogue works; "killed", he lies there a while and gets up with a quip.
