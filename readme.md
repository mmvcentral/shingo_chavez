# GB Shingo Yabuki (M.U.G.E.N)

## Introduction

This package is a **M.U.G.E.N** character named **GB Shingo Yabuki**, shown in-game as **Shingo**. The implementation is credited to **Luis Alberto / Chavez 2705** (see `shingo_chavez.def`). The design is based on **Shingo Yabuki** from SNK’s *The King of Fighters* series: an enthusiastic fighter who idolizes **Kyo Kusanagi** and fights with a self-taught style inspired by Kyo’s techniques, mixing reckless energy with genuine growth as a martial artist.

**Rights:** Shingo Yabuki and related IP are owned by **SNK CORPORATION**. This fan work is not official. Third-party sprites, sounds, or code fragments may carry separate credits inside the files.

## Documentation index

| Document | Purpose |
|----------|---------|
| [docs/TRANSLATION.md](docs/TRANSLATION.md) | Original non-English or garbled comments and the English replacements used in `template.cmd`, `common1.cns`, and `template.air`. |
| [docs/log.md](docs/log.md) | Author metadata, maintenance log, and archived text from the old mismatched readme. |

---

## Fight system architecture

### File roles

| File | Role |
|------|------|
| `shingo_chavez.def` | Character header: display name, author, file list, palette defaults. |
| `template.cmd` | Command definitions (inputs, specials, supers) and `State -1` AI triggers. |
| `template.cns` | `[Data]`, `[Size]`, `[Velocity]`, `[Movement]`, `[Quotes]`, and character-specific states (normals, specials, win/intro, custom systems). |
| `Settings.cns` | Round init state **5900** (variable reset, intro routing). |
| `common1.cns` | Shared engine-style states: movement, jump, run, backdash, super jump, guards, standard hit reactions, ground/air recovery, **custom get-hit** branches for specific opponents’ moves, guard crush, and KO. |
| `M.U.G.E.N1.1.cns` | **1.1-only** helper states for **Zoom** (camera scaling during supers / win sequences), e.g. states **2510–2514**. |
| `template.air` | Animation lists, CLSN boxes, FX sequences (hitsparks, Astral/super backgrounds, palette UI, etc.). |

### Core loop

1. **Constants** in `template.cns` define life, attack/defence, juggle points, friction, jump and run speeds, and **persistent variable** indices (`IntPersistIndex`, `FloatPersistIndex`).  
2. **Commands** in `template.cmd` map inputs to symbolic names; **State -1** blocks chain AI decisions (walking, jumping, combo tiers) into concrete `ChangeState` targets.  
3. **common1.cns** provides locomotion and hit reactions so the character obeys MUGEN’s default physics unless overridden.  
4. Character-specific **attack states** in `template.cns` attach `HitDef`s to animation actions; **helpers/projectiles** use `Helper` / `Projectile` as implemented in those states.  
5. **Partner-specific get-hit** (e.g. wall bounce, slam, custom anim) lives in `common1.cns` under dedicated `Statedef`s (examples include custom sequences in the **1025–1028**, **2150–2152**, **2160–2163**, **5980–5982** ranges), so other characters’ supers can reference consistent victim behavior.

### AI (opponent / “counter party” behavior)

AI logic is concentrated in `template.cmd` under **State -1** and uses `ailevel`, distance, `stateno`, and combo variables (e.g. `var(3)`) to pick attacks. Sections include:

- **AI walking / running / jump** — approach and spacing.  
- **AI air combo** — tiers labeled in English in the source (**weak / medium / heavy** air normals) mapping to appropriate attack states.  
- **AI ground combo** — **weak / medium / heavy** standing and crouching routes, plus **crouching hook** and related chains, driven by distance and previous hit contact.

Human opponents are not “counter-coded” here; instead, **reactions to their attacks** are implemented as **custom get-hit states** in `common1.cns` when a move expects a specific fall, wall stick, or slam animation.

### Notable animation groups (see `template.air`)

- **Movement:** stand, walk, turn, jump, land, run, backdash, super jump dust (**2222**).  
- **Combat:** normals and specials use dedicated `[Begin Action N]` blocks; hitsparks **2100–2102** (small / medium / heavy).  
- **Systems:** guard spark **90**, parry spark **7012**, super / Astral-related FX (**3730+**, **7500**, **23100**, **30000**, etc.), **PERFECT** text (**30050–30051**), palette-select arrows (**12345–12348**).  
- **Throws / misc:** throw escape reference **5945**; blank helper anims **9999**; pause overlays **9100**, **831**, **841**.

Commands named in `template.cmd` (Romanized Japanese / English labels) include **GeShikiKakeHouRin**, **BurningShingo**, **ShikiAraKamiMikansei**, **ShikiDokuKamiMikanseii**, **ShingoKinseiOreShikiNieTogi**, **ShikiOniYakiMikansei**, **ShikiOboroGurumaMikansei**, **Hiji Otoshi**, and **GuardCancel**, aligned with Shingo-style special and super motions.

---

## License

This distribution is provided for **non-commercial** fan use in the M.U.G.E.N community.

**Creative Commons:** The packaging and documentation added here are released under the **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International** license (**CC BY-NC-SA 4.0**). You may share and adapt the documentation and non-proprietary additions under the same terms, with credit to **Luis Alberto / Chavez 2705** and a link to the license:  
https://creativecommons.org/licenses/by-nc-sa/4.0/

**SNK and third-party assets:** Character names, original artwork, and trademarks remain with their owners. This readme does not grant any license to SNK intellectual property or to assets whose license is defined only inside the original author’s files.
