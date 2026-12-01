# Adventure Hub

A WeiDU mod for Baldur's Gate II: Enhanced Edition with EET. You come in out of the
fog to an inn that sits in a domain of its own, outside time, and nobody leaves by the
front door. The people inside open the way to other places: Najim, the djinni from
the Black Pits, held here like everyone else, can part the mist and open a portal to the start of Baldur's Gate
or of either Icewind Dale campaign. The long-term aim is a toolbox that other
adventures, including mod-added ones, can plug into.

Filename prefix: `S9`. The plan, what is decided and what is open: [docs/design.md](docs/design.md).

## Status

Milestone 1: the inn and the opening cutscene.

- `S9YARD`: a meadow among trees made for the hub (`yard/`, built with MapSmithEE), night and fog, used only in the opening cutscene.
- `S9HUB1`: the tavern Black Pits II starts in (`OH8000`, part of BG2EE), one room,
  emptied and revealed. Its way out only shows the mist.
- `S9CUT01`: the cutscene that walks the party in out of the fog.

Milestone 2 (in progress): the three-way opening.

- `S9NAJIM`: Najim, the djinni from the Black Pits (a copy of `OHBNAJIM`). He opens a portal.
- `S9PORT`: the portal. Talking to it offers Candlekeep (BG1), Easthaven (IWD1) and
  Targos (IWD2) and shows the view through it. Stepping through starts a trip
  cutscene (`hub/baf/S9GO1.baf` to `S9GO3.baf`) that moves the whole party, the way
  EET's own transitions do, to where that story begins: outside Winthrop's inn, the
  Winter's Cradle in Easthaven, or Targos. No EEex needed.
  It does not switch campaigns (`MoveToCampaign` moves the party to the campaign's own
  start by itself), and it skips IWD_EET_Integration's launcher areas.
- Easthaven and Targos are offered only when their areas (`ID1006`, `IW1000`) exist,
  which IWD_EET_Integration adds.
- Amn (Shadows of Amn) uses EET's own way from the end of BG1 straight to SoA, skipping
  SoD (`C#EBG122`, then `K#TELBGT`): Irenicus' dungeon, the SoA intro, the gear gone.
  The party is first raised to a new SoA character's XP (`STARTARE.2DA` `START_XP`,
  89000); anyone with more keeps theirs, and the level-ups are left to the player.
- A new Baldur's Gate game starts in the hub (`hub/start.tpa` points BG1's start files at
  the yard). The mist asks: follow the lamps into the inn, or keep to the road and begin
  in Candlekeep as usual (where BG1's start files pointed before, other mods' changes
  included). A separate campaign entry crashed the engine at Venture forth.
- The hub has no music or tavern chatter, and the yard is always night without touching
  the game clock.

The main component (0) always gives the portal its doors to Candlekeep and Amn (the
Amn door uses EET's direct BG1-to-SoA transition). The Icewind Dale doors are
components of their own, offered only when the mod they lead into is installed
(`hub/portal.tpa`): 11 Easthaven (needs IWD1_EET), 12 Targos (needs IWD2_EET).

Component 21 (needs IWD1_EET): the crossing from Icewind Dale. Najim, in human form
outside Hjollder's hut in Kuldahar, sends an Icewind Dale party to Ulgoth's Beard
(with Mendas' sea charts) for Ice Island, Werewolf Island and Durlag's Tower, with the
world map off for the visit, and brings them home again.

Component 22 (needs IWD_EET_Integration's component 160): the crossroads door to
Dragon's Eye. A BG1 party back in the hub at its first gate can step through to
Dragon's Eye, in that mod's own version for a party that has never been to Icewind
Dale; Najim by the entrance brings them back.

Optional component 1: the Nameless One (`S9TNO`), Planescape: Torment's hero, in the
tavern as an easter egg: his own animation (PST's sprites in Icewind Dale's layout),
his dialogue, and a body that won't stay dead. Najim can tell you about him.

Not yet built: the separate campaign entry on the new-game screen (see
`docs/testing.md`), the XP rules for each path, more people in the inn, and the
adventure registry.

## Install

Requires BG2EE with EET installed. Copy `adventurehub/` and a WeiDU executable renamed
to `setup-adventurehub` into the game folder, then run `setup-adventurehub`.

## Layout

```
adventurehub/
  adventurehub.tp2       installer
  lib/s9_area.tpa        area cloning and patching helpers
  hub/install.tpa        the install steps for component 0
  hub/portal.tpa         the portal's doors, compiled again by each IWD door component
  hub/areas.tpa          builds the yard and the tavern
  hub/people.tpa         Najim, the portal, and where each destination starts
  hub/beard/             Najim in Ulgoth's Beard, who sends a party back to the hub
  crossing/              component 21: the crossing from Icewind Dale to Ulgoth's Beard
  dragoneye/             component 22: the crossroads door to Dragon's Eye
  hub/baf/               area scripts and cutscenes (S9GO*: the trips)
  hub/dlg/               dialogues
  tno/                   component 1: the Nameless One (animation, creature, dialogue,
                         tno/sounds for his voice)
  yard/                  the yard's graphics and maps (night tiles made from its day tiles)
  portrait/              portraits (S9APTLZ.bmp: the portal; S9TNO.bmp: the Nameless One)
  tra/english/           all player-facing text
docs/testing.md          how to test each milestone in game
```

## Credits

- **SubtleDoctor:** the Dragon's Eye door (component 22) builds on his
  IWD_EET_Integration (its easter-egg mode and variables), and the planned Black Pits I
  door builds on his BP_in_BG.
