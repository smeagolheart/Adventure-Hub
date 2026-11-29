# Adventure Hub: design

What the hub is for, how its pieces fit together, and what is still open. Decided
points are stated plainly; anything not settled is under **Open questions** in its
section. The build and test steps live in [testing.md](testing.md).

## The idea

You come in out of the fog to an inn outside time: a domain of its own, a generic
domain of dread (not Ravenloft). Nobody leaves by the front door. The people inside
open the way to other places, and each story you can play begins from here.

Principles:

- **Doors are people.** Someone in the inn offers a destination in dialogue and opens
  a portal. One person can offer several. For now that is Elminster, trapped here like
  everyone else. He opens the portal, and the destination is chosen by talking to the
  portal itself. Met later out in the world, he does not remember you.
- **No level gates at the start.** Every door the portal offers is open from the first
  visit. A door to a later story raises the party to the experience a new game there
  would start with (that start file's `START_XP`). Anyone with more keeps theirs, and
  the level-ups are left to the player.
- **Stands alone, built from components.** The hub relies on as few other mods as it
  can. A door to a mod's content is offered only when that mod (and the matching hub
  component) is installed.
- **Puns are welcome** in what people and portals say.

## The shape of a playthrough

Three stages, each opening on to fewer, later choices than the last:

1. **The start**, at level 1, in the hub. A new Baldur's Gate game begins in the yard.
   The mist offers the walk into the inn, or skipping it and beginning in Candlekeep.
2. **The crossroads**, at about level 8–9, from inside a story. At a natural break,
   Elminster sends a message through the mist and offers only the higher-level
   choices: never a level-1 start again.
3. **The gate: Shadows of Amn.** Once you are in BG2 there is no going back to BG1 or
   to the early Icewind Dale starts. Anything from them that still fits comes to you
   as side adventures offered from inside BG2 (as IWD_EET_Integration already brings
   some IWD content in).

```
            start (level 1)              crossroads (~8-9)          gate
 hub ─┬─ Candlekeep (BG1) ──────── Ulgoth's Beard? ─┐
      ├─ Easthaven (IWD1) ──────── Kuldahar? ───────┼──► Shadows of Amn ──► ToB
      ├─ Targos (IWD2) ─────────── ? ───────────────┘      │                 │
      └─ Amn (SoA, raised to its XP) ───────────────────────┘          side adventures
                                                                     (BP2 hook in ToB?)
```

## Doors

### At the start (the portal)

| Door | Where it leads | XP | Needs | Status |
|---|---|---|---|---|
| Candlekeep | BG1's own start (BG1's start files, read at install, so Candlekeep Revisited's start is kept) | — | — | Done |
| Easthaven | The Winter's Cradle, where IWD1 begins | — | IWD_EET_Integration's areas | Done |
| Targos | Where IWD2 begins | — | IWD_EET_Integration's areas | Done |
| Amn | EET's own BG1-to-SoA transition, skipping SoD: Irenicus' dungeon | SoA's `START_XP` (89000) | EET | Done |
| Neverwinter | NWN's start | ? | NWNForBG | Later, through its existing messenger |

The skip in the yard ("Keep to the road") goes to Candlekeep the same way the portal
does.

**Open questions**

- Do SoD and ToB get start doors too? SoD starts at 64000 XP (`SODSTRTA`), ToB at
  2500000 (`25STARTA`).
- What happens to the BG1 save state on the Amn door? EET marks BG1 as over
  (`ENDOFBG1`). Should Amn be offered only at the start and the crossroads, or anywhere?

### At the crossroads (about level 8–9)

Offered by Elminster's message through the mist, at a natural break in each story.

| Story | Where the message comes | Offers |
|---|---|---|
| BG1 | Ulgoth's Beard, probably | Amn, SoD?, IWD mid-game entries? |
| IWD1 | Around Kuldahar, where its areas start linking differently | Amn, others? |
| IWD2 | Not chosen yet | Amn, others? |

**Open questions**

- What "natural" means for each story: a quest step, an area, a chapter change?
- Does the story you leave stay paused in the same save, so you can come back to it, or
  does leaving end it? The gate rule says Amn ends what came before; a side trip that
  is not Amn might not.
- Which mid-game IWD entries exist, and at what level?

### Inside BG2 (side adventures)

Hooks from inside SoA or ToB to content that would otherwise be cut off by the gate.

**Open questions**

- Where the hook in SoA goes, and at what level. It may be a similar range to the
  BG1 crossroads, or a little higher.
- Black Pits II as a side adventure offered in ToB.
- How much of this IWD_EET_Integration already covers.

## Other mods

| Mod | How the hub uses it |
|---|---|
| EET | Required. The Amn door uses its direct BG1-to-SoA transition (`C#EBG122`, `K#TELBGT`). |
| EEex | Required. Moving the party (`M_S9HUB.lua`). |
| IWD_EET_Integration | Optional. Its areas make the Easthaven and Targos doors appear. The hub skips its launcher areas, which are made for a finished BG1 party. |
| Candlekeep Revisited | Optional. Its start is kept, and its opening fades in by itself on arrival. |
| BP_in_BG (subtledoctor) | Not used. It is probably fine for the Black Pits on its own; its license allows reuse with credit if the hub ever needs it. |
| NWNForBG | Later, for a Neverwinter door. |

## The inn

- The yard (`S9YARD`) is a copy of the Friendly Arm Inn's exterior: always night,
  fog, no music. It is only seen in the opening.
- The inn's three floors (`S9HUB1`–`S9HUB3`) are copies of its interior, emptied.
  Elminster waits on the ground floor; his portal opens beside him.
- The Friendly Arm art is a stand-in. A misty arrival area of the hub's own (SFisch's
  fan-art Crumbling Chapel, or an area another modder contributes) could replace the
  yard later.

**Open questions**

- Who else lives in the inn, and which doors do they hold?
- What else is on the second floor?

## How a trip works (technical notes)

What the game turned out to need, so later doors follow the same rules:

- **Moving the party:** `S9_Go(n)` in `lua/M_S9HUB.lua` runs `LeaveAreaLUA` on each
  party member instantly. Queued moves and `ActionOverride` were dropped during
  cutscenes. Dialogue actions must pass plain numbers: the engine drops braces when it
  compiles them.
- **No `MoveToCampaign` for BG1 and IWD:** it would send the party to that campaign's
  own start. For SoA the hub hands over to EET's transition, which uses it.
- **Weather is global:** every way out of the hub clears it (`Weather(NOWEATHER)`).
  Starting fog restarts it from nothing, so the yard starts it early.
- **The clock:** the hub never moves it. The yard keeps its night graphics instead.
- **Fades:** the trip fades out and back in itself, except when the place it arrives
  at plays its own opening (Candlekeep Revisited's), which fades in by itself.
- **A new game starting in the yard:** the yard is listed in `MASTAREA.2DA` (the game
  crashed without it). It also fades to black and waits a second before the mist
  speaks (the screen stuck black when the mist spoke straight away).

## Backlog

- The hub's own XP: a background XP feature in the spirit of the XGT XP book, and XP
  tuned to where you start.
- Balance: lean toward starting from the easier IWD versions and buffing up, keeping
  XP low, rather than weakening enemies.
- Reveal Targos on the world map (the IWD2 start can't open it).
- After the Amn door, quitting to the main menu shows the BG1 screen with BG2 music
  (Infinity UI++ remembers the campaign picked at the start).
- Reinstall with Infinity UI++ 1.41 and the hub's fixes.
- Rewrite the placeholder lines for the Amn door (@526, @607).
