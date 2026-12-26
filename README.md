<p align="center"><img src="src/main/resources/assets/ragdolldeaths/icon.png" width="128" alt="Ragdoll Deaths icon"></p>

<h1 align="center">Ragdoll Deaths</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Minecraft-1.20--26.4-62b47a" alt="Minecraft 1.20-26.4">
  <img src="https://img.shields.io/badge/loaders-Fabric%20%7C%20Quilt%20%7C%20NeoForge%20%7C%20Forge-4a7bbf" alt="Fabric, Quilt, NeoForge, Forge">
  <img src="https://img.shields.io/badge/side-client-8a8a8a" alt="Client-side">
  <img src="https://img.shields.io/badge/license-MIT-blue" alt="MIT license">
</p>

A small, client-side visual mod. When a mob dies, its body becomes a real physics ragdoll: it is thrown by the killing blow, tumbles over whatever blocks are there, comes to rest, and disappears about 5 seconds later in a puff of smoke where it lay. Nothing changes gameplay.

## Requirements

| | |
|---|---|
| Minecraft | Java Edition **1.20 to 1.20.6**, **1.21 to 1.21.11** and **26.1 to 26.4.1** (Quilt up to 26.3; NeoForge from 1.20.1; Forge: every version that has a Forge release) |
| Loader | **Fabric** 0.18.0+, **Quilt** 0.30.1+, **NeoForge** or **Forge** |
| Required mod | None: on Fabric and Quilt the parts of Fabric API it uses are inside the jar |
| Optional | **Mod Menu** on Fabric and Quilt, for the in-game settings screen |
| Java | 17 for 1.20 to 1.20.4, 21 for 1.20.5 to 1.21.11, 25 for 26.x |

## Installation

There are three jars for each loader: 1.20.x, 1.21.x and 26.x. Pick the one for your loader and game version, for example `Ragdoll Deaths v1.2.4 - NeoForge 26.x.jar` or `Ragdoll Deaths v1.2.4 - Fabric 1.20.x.jar`, and put it in your `mods` folder. No Fabric API or Quilted Fabric API is needed: the Fabric and Quilt jars carry the parts of Fabric API they use, made for each game version, and a Fabric API you have anyway is used instead when it is newer. Add Mod Menu on Fabric or Quilt if you want the settings screen. The ragdolls themselves are in Frostfleee Library Modules, which comes inside the jar: nothing else to install. NeoForge and Forge have the settings screen built in, under *Mods → Ragdoll Deaths → Config*.

The mod is **client-side**. Servers don't need it: in multiplayer, each player who installs it sees the ragdolls on their own screen. It can be installed on a server too, where it does nothing but turn on [Ragdoll Stuff](../Ragdoll%20Stuff)'s death bodies (Ragdoll Stuff makes dead mobs into bodies only with Ragdoll Deaths installed alongside it); no rendering code ever loads server-side.

## Physics bodies (1.1.0)

From 1.1.0 a dead mob is a set of rigid parts joined at its joints, simulated on your client only.

- **Thrown by the blow.** Melee hits knock the body back from the part that was struck; Knockback, sprint hits and Punch throw it further. Arrows hit the part they pass through. Creeper and TNT blasts fling bodies away and are blocked by walls. A mace smash drives the body down.
- **Real contact.** Bodies land on stairs, slabs and fences, slump against walls, pile on each other, slide on ice, bounce on slime, hang in cobwebs and sink into powder snow.
- **Fall reflexes.** Arms are thrown out in a forward fall and the chin tucks in a backward one, and a body that has landed twitches a little, less and less (Leg Kicks). Apart from that a body is limp from the moment it dies.
- **Lying bodies react to the world.** An explosion or a wind charge near a body that already lies there throws it, and a piston pushes it along. Arms and legs never pass through each other, and an elytra on the back has a shape of its own, so its wings stop at the ground and walls.
- **Hold and push bodies (1.2.2).** Look at a body within reach: a thin white outline shows around it, with "LMB - Hold" and "RMB - Push" under the crosshair. Hold the left mouse button to hold it (it hangs in front of you and swings round with you as you walk and turn; let go to drop it), press the right one to shove it. Only you see it move. While you are fighting, your clicks go through bodies to the mobs; stop swinging for a moment to hold or push one (Fight Through Bodies, on by default).
- **Water and lava.** Bodies float and are carried along by currents; soul sand bubble columns lift them fast and magma ones pull them down. Lava burns black exactly the pixels that touched it, on the skin, on a mob's second skin (a horse's markings, a villager's clothes, a sheep's wool) and on armor, horse armor and carpets too; a held item burns black with the hand that held it in the lava. Netherite and anything else that does not burn in lava keeps its look.
- **Special mobs.** Skeletons always come apart: at once from a hard blow, where they land after a gentle death, and on their own after 1.5 seconds when they never land (in the void, in deep water). A snow golem's pumpkin rolls off, blaze and breeze rods drop free, spiders flip and curl.
- **Riders.** A rider that dies on a living mount (a skeleton horseman, a spider or chicken jockey, a pillager on a ravager, a player on a horse) is a physics body too: it leaves the seat with its mount's momentum, pushed away from the blow, and tumbles to the ground. A mob seated in a **boat** or a **minecart** gets a body too, and slumps out of the seat with the vehicle's momentum.
- **Elytra and swallowed blocks.** An elytra stays on the back of the body that wore it and turns with it, and the block a sulfur cube has swallowed turns and falls with the cube.
- **Mannequins** get a body like a player's.
- **Pushing bodies.** Walk into a body and it slides along in front of you; living mobs push bodies too. It only goes one way: nothing about how players or mobs move changes.
- **Stuck arrows.** Arrows that hit a mob stay in its dead body, as they do on players, and follow the part they are in. A second setting, off by default, shows them on living mobs too. With Arrow Sync each one sits exactly where it hit.
- **Knees and elbows (off by default).** Limbs bend in two the way a person's do, up to 89 degrees, hinged at the front of the knee and the back of the elbow. No effect while Dismemberment is on.
- **Dismemberment (off by default).** At every death the head, arms and legs come off the body where they meet it, and lie loose until the body goes. With Blood on, the cuts spray and drip blood. Skeletons, snow golems, blazes and breezes still come apart their own way. Every part that came off is a thing of its own: only the part you look at is outlined, holding or pushing one moves no other, however far apart they are, and each goes in its own puff of smoke. On a server with Ragdoll Stuff, the corpses its server runs lose their limbs by the server's setting, the same for every player.
- **Burning bodies.** A mob or player that dies burning keeps burning on the ground until water, rain or powder snow puts it out, and a body that rolls into lava or fire catches fire.
- **Sounds.** Thuds, splashes and bone clatter, heard only by you.
- **Blood (off by default).** Drops and a fine red mist from where the killing blow struck, drips while the body is fresh, and a splatter on a hard landing. Drops leave small stains where they land, on the ground or a wall, which fold over the edges of blocks and go when their block is broken, a pool spreads under a body once it lies still, and stains fade away after about half a minute. Dead bodies have blood on their skin around the wound, and living mobs that are hurt show more blood the more they are hurt. Bones, golems, slimes, blazes, breezes, shulkers, allays, vexes and mannequins never bleed, and nothing bleeds in lava. It is all drawn only on your screen.

Turn **Physics Bodies** off in the settings to get the hand-made animations of 1.0 back. The sections below describe those animations; with physics on they are not used.

## What it does

Each death is a short, hand-tuned animation with joints, not a stiff tip-over. The mod reads the model's own named parts (`head`, `right_arm`, `left_hind_leg`, `tentacle3`, …), so the limbs of vanilla mobs, and of most modded mobs, move on their own. Armor and held items follow the limbs they're attached to.

The animation is picked from data the client already receives: the final damage source, the surroundings and the body plan.

**Two-legged mobs** (zombies, skeletons, villagers, illagers, golems, players):

| Death | Animation |
|---|---|
| Hit from the front | Head snaps back and the arms reach up while the body falls backward. One leg kicks. Just after the back hits the ground, the arms splay out and the head rolls aside. |
| Hit from behind | The body arches, then the arms are thrown forward to break the fall. It lands face down with the head turned. |
| Hit from the side | The body twists away from the blow. One arm is flung across the body, the other swings wide, and the legs scissor. |
| No direction (poison, magic, starving) | The knees give out into a kneel, the head droops, then the body folds forward onto its face. |
| Fall damage | The knees buckle on impact and the body slams flat, spread-eagled. |
| Water | Rolls slowly onto its back with arms drifting up and out. |
| Lava | Arms flail overhead as it tips back and sinks. |

**Four-legged mobs** (livestock, horses, donkeys, llamas, camels, wolves, cats, bears, hoglins, sniffers):

Whatever pose the mob died in (a horse rearing from the hit, a sitting wolf or cat, a sleeping fox, a grazing sheep, a sitting camel) is cleared, so it falls from a normal standing pose. The body keeps the heading it died with instead of turning while it falls. Their legs have no knees, so they stay nearly straight; the body does the falling, and it never pitches forward or back, so neither end sinks into the ground. Front and back hits roll the body to a side that varies per mob. Large animals rest on their real torso width, not their wider collision box, so they lie flat on the ground.

| Death | Animation |
|---|---|
| Hit from the side or no direction | Sways away from the blow, the legs give a little, and it rolls over onto its side. Once down, the legs stretch out stiffly with a couple of fading kicks and the head settles to the ground. |
| Hit from the front | Braces its front legs and tosses its head as it staggers back a step, then rolls onto its side. |
| Hit from behind | Kicks its hind legs out and dips its head as it stumbles forward, then rolls onto its side. |
| Fall damage | Belly flop with the legs splayed out sideways. |
| Water | Rolls onto its side, paddling weaker and weaker. |
| Lava | Thrashes while sinking. |

**Other body plans:**

| Mob | Animation |
|---|---|
| Spiders and other angled-leg crawlers | Legs flare, the body flips onto its back, and the legs curl about 70% of the way in with a faint twitch. |
| Bats, phantoms, parrots, chickens | The wings stop flapping, settle to rest and only quiver faintly, and the feet tuck. Flyers keep momentum and spiral down. |
| Bees | A short burst of weakening wing buzz, then the wings droop. |
| Allays, vexes | Fall like bats: the wings go still and the body spirals down and lies where it lands. |
| Blazes | The fire goes out: the circling rods slow to a stop and drop one by one, tipping over flat and rolling out around the body, while the head falls, bounces and rolls over onto one face, away from the blow. |
| Breezes | The whirlwind gives out: it flares once, then unwinds and shrinks into the ground. The head drops and bounces, landing upright and still facing ahead, and the three rods clatter down flat around it. |
| Ghasts and happy ghasts | Drop with gravity, tentacles streaming upward, then splay flat on landing. |
| Fish, squid, dolphins | Fins flop out of water and slow to a stop in it. Squid tentacles curl in. In water they roll belly-up and float. |
| Guardians and elder guardians | In water: convulses with its spikes shot out and its tail lashing, then slowly rolls belly-up as the spikes sink back in and the tail goes still. On land: flops twice, then rolls onto its side. The elder is slower and heavier. |
| Nautiluses | The body pulls back into the shell. In water the shell turns its opening up and floats away; on land it rocks and tips onto its side. A zombie nautilus's rotten body slumps half out of the shell and hangs instead. |
| Slimes and sulfur cubes | The hit stretches the body tall as it leans away, then it slumps into a wide puddle and wobbles like jelly before settling. Splitting is unchanged. |
| Magma cubes | Stiffer: they fold down in three stacked steps, like a collapsing accordion, with a small clack at each step. |
| Shulkers | With Physics Bodies off, the shulker disappears the moment it dies and breaks apart into the same particles, in the same spots and number, as breaking a shulker box of its color (purple for an undyed shulker), with the box's breaking sound. With physics on it tumbles first and breaks when its time is up. |
| Anything else | The head droops, arms hang, and tails, ears and jaws go slack. |

**Special deaths:**

| Mob | Animation |
|---|---|
| Skeletons, strays, wither skeletons, bogged | The legs give out and the skeleton drops onto its pelvis, then comes apart. The skull pops off and rolls away from the hit, the arms and legs clatter flat, and the ribcage lands in the pile. Armor and held items stay with their bones. |
| Snow golem | The snow body melts into a flat patch. The pumpkin keeps its shape, rides down on top, then tips off backward. |
| Warden | Staggers and sinks to its knees, stays kneeling a moment with its head hanging, then slowly tips forward and lies face down with its arms stretched out past its head. Its body stays an extra second. |
| Creeper | The four stubby legs buckle out a little and the tall body sags onto them, then it tips over away from the blow and lies flat with its head rolled aside. A fall does the same, faster. |
| Ravager | Reels from the blow, its legs splay out and it sinks heavily onto its belly, then its jaw falls open. The head keeps its height, and it stays upright on its belly and never rolls over. |
| Armadillo and frog | Flips onto its back with its head, tail and limbs curled up. |

In lava the special mobs use their normal body-plan death.

**Physics.** Bodies move through the world on their own once they die:

- **Real motion.** A thrown, flying or drifting body is moved each tick with gravity and air drag, and collides with blocks the way mobs do. It lands on the real floor, stops against walls and ceilings, bounces on a hard landing and slides to a stop. A mob that dies while falling, or is knocked off a ledge, falls exactly as the game moves its corpse, so it lands where the mob really lands.
- **Bodies don't go through walls.** A body falling over beside a wall comes to rest slumped against it instead of swinging into it.
- **Limbs with weight.** Every arm, leg, head, tail, ear and wing is a damped spring around the animation's pose, pushed by real forces. Limbs lag behind when the body starts to fall, keep swinging when it stops short on the ground, are flung toward the killing blow, float during a fall and are slammed down by a hard landing. They sag under gravity as the muscles go limp. Every swinging limb collides with the world: it stops against the ground or a wall instead of going into it, and an arm the animation would fling into a wall folds back down along the body.

**Explosions.** A mob killed by a creeper, TNT, a bed in the Nether or any other explosion is thrown far through the air, away from the blast. It plays its normal death on the way, the one for a hit from that direction, with its limbs trailing. Then it lands with a bounce and slides to a stop. Every explosion death throws the body: about 35 blocks right at the blast, about 10 at the edge of its reach. Heavy mobs like the iron golem and ravager fly less far, and a mob whose Blast Protection absorbs the push dies normally in place. Walls and ceilings stop the body, and a body thrown off a ledge lands on the floor below.

**Riders** (with Physics Bodies off). A rider that dies on a mob it's riding is thrown off instead of dying in the saddle. This covers skeleton horsemen, spider and chicken jockeys, illagers on a ravager, and a player on a horse or camel. The rider is pushed away from the blow, carried along by its mount's momentum, and plays its fall-impact death once it hits the ground. Riders in boats and minecarts slump out of the seat and fall with the vehicle's momentum; riders over water or lava keep the vanilla death.

**Uneven ground.** Bodies lie along the ground they fall on. A body that topples against stairs, a slab or a hillside rests tilted up on it instead of sinking in, and one that falls over a step drapes down over the edge (by at most 40° up and 30° down). The ground is measured once, where the body comes to rest.

**Deaths in mid-air.** Any mob that dies more than about 1.5 blocks above the ground (knocked off a ledge, shot while jumping from a height) keeps falling under gravity with its limbs trailing upward. This includes a mob that dies standing on a ledge and is knocked off by the killing blow. Its death animation, the fall-impact version, only starts once the body actually lands, wherever that is: on blocks placed or broken during the fall, or on the ground far below after drifting past a ledge. A body still in the air when vanilla removes the mob keeps falling and stays until it lands, for up to 10 seconds. Only over the void, with no floor within 96 blocks below, does it disappear in the air, after 3 seconds (`ghostMaxTicks`). Flying mobs, from bats and phantoms to ghasts, fall the same way. A body that falls into water floats and rolls over instead of slamming flat; one that falls into lava sinks.

**Deaths in water.** A body that floats up (or sinks, with `waterBehavior` set to `SINK`) speeds up as it goes and stays until it reaches the surface or the bottom, plus half a second. If it hasn't got there after 3 seconds (`ghostMaxTicks`), it disappears where it is. **Flowing water carries the body** along with the current, around corners and against the banks, until it vanishes. This goes for mobs that die in water and for bodies that fall or are thrown into it; how long the body stays doesn't change.

Heavy mobs move slower and with less overshoot. Babies are a little quicker. While the ragdoll is shown, the red death tint is hidden; normal hits still flash red exactly as in vanilla. Vanilla's death poof is moved: instead of puffing where the mob stood when vanilla removes it, the body puffs where it actually lay when it disappears, with vanilla's death smoke plus a few silverfish (infested) specks. Shulkers only break into their shulker box particles.

### Kept vanilla on purpose

These keep the plain vanilla death: the **Ender Dragon** and **Wither** (scripted boss deaths), **armor stands** (they break rather than die), and the **Creaking**.

**Players** get ragdolls by default; turn `playerRagdolls` off to give them the vanilla death.

## Configuration

On NeoForge and Forge, or on Fabric and Quilt with **Mod Menu** installed, open *Mods → Ragdoll Deaths → Config* for the **Ragdoll Settings** screen, with what each setting does written under it and a *Reset to Defaults* button. Changes apply as soon as you press *Done*. Otherwise, edit `config/ragdolldeaths.json`; it's re-read every time you join a world. Invalid values are clamped, and if the file is unreadable the mod logs a warning and uses the defaults.

The key **Turn Ragdoll Deaths On/Off** does the same as the first setting in the middle of a game: pick a button for it under Ragdoll Deaths in the game's Controls (it has none at first). Every other switch has a key of its own too: pick it with the small button beside the switch, in the Keybinds section, or in the game's Controls.

**General**

| Key | Default | Meaning |
|---|---|---|
| `enabled` | `true` | Turns the death animations on or off. When off, every mob and player dies with the normal Minecraft animation. |
| `playerRagdolls` | `true` | Animate players, yourself included in third person. |
| `bodyLifetimeTicks` | `100` | Body Lifetime: how long a body stays, with Physics Bodies on or off, in ticks (20–1200, 1 to 60 seconds on the settings screen). Past vanilla's 20 ticks the body is drawn client-side after the server removes the mob. |
| `animationSpeed` | `1.0` | With Physics Bodies off: plays every death faster or slower (0.5–2). |
| `maxRenderDistance` | `64.0` | Deaths farther from the camera use the vanilla death. |
| `maxActiveRagdolls` | `64` | Max Bodies: the most bodies at once, physics bodies included. When another physics body is needed the oldest one goes; past the cap, deaths use the vanilla death. |
| `blood` | `false` | Blood: drops, stains on the ground and walls, and blood on dead bodies and on hurt living mobs. |
| `dismemberment` | `false` | Dismemberment: at every death the head, arms and legs come off (physics bodies only). |
| `hideDeathTint` | `true` | Hide the red tint on dying bodies. |
| `stuckArrows` | `true` | Arrows that hit a mob stay in its dead body. |
| `stuckArrowsOnLiving` | `false` | Living mobs show their stuck arrows too (needs `stuckArrows`). |
| `arrowSync` | `true` | Arrows stay exactly where they hit, on the living mob and on its body (needs `stuckArrows`). On a server with Ragdoll Stuff, the server's value is used. |
| `arrowsNailBodies` | `true` | An arrow that kills a mob close to a wall nails the body there (needs `arrowSync`, and is off without it). On a server with Ragdoll Stuff, the server's value is used. |

Files from 1.2.0 and older may also hold `maxBodies`, `muscleSeconds` and `skeletonsBreak`. They still load; those three are ignored, and dropped the next time the file is written.

**Motion**

| Key | Default | Meaning |
|---|---|---|
| `hitReactionStrength` | `1.0` | Push from the killing blow (0–2). At `1.0` the body moves about 0.35 blocks. |
| `bounceStrength` | `1.0` | With Physics Bodies off: bounce and settle on landing (0–2). |
| `limbAnimation` | `true` | With Physics Bodies off: animate heads, arms, legs, wings and tails. Off moves the whole body only. |
| `legKicks` | `true` | Fading kicks, twitches and paddling after landing. |

**Environment**

| Key | Default | Meaning |
|---|---|---|
| `waterBehavior` | `FLOAT` | `FLOAT`, `SINK` or `NEUTRAL`, for land mobs dying in water. A floating or sinking body speeds up as it goes and stays until it reaches the surface or the bottom, up to `ghostMaxTicks`. Water mobs always float. |
| `lavaSink` | `true` | Sink into lava. |
| `fallImpact` | `true` | With Physics Bodies off: slam flat on fall-damage deaths. |
| `throwRiders` | `true` | Throw a rider that dies on a mob it's riding off its mount. Off, those riders keep the vanilla death. Riders in boats and minecarts always get a body. |

**File only.** Both apply with Physics Bodies off. `wardenExtraTicks` (default `20`, 0–60) is the Warden's extra time, and `ghostMaxTicks` (default `60`, 20–100) is the longest a body may keep falling over the void (with a floor below, it falls until it lands), or floating up to the surface or sinking to the bottom in water. These two aren't on the settings screen.

**Lists**

| Key | Default | Meaning |
|---|---|---|
| `excludedEntities` | `[]` | Entity ids that always keep the vanilla death, e.g. `"mod_name:mob_name"`. A bare name means `minecraft:`. |

### Physics settings

| Setting | Default | What it does |
|---|---|---|
| Physics Bodies | On | Real physics bodies. Off brings back the 1.0 animations. |
| Physics Quality | Medium | Low is lighter and bodies stop piling on each other; High is steadier in piles. |
| Knees and Elbows | Off | Cuts arms and legs in two so bodies bend at the knee and elbow, only the way a person's do and up to 89 degrees. |
| Dismemberment | Off | At every death the head, arms and legs come off the body and lie loose until it goes, bleeding from the cuts when Blood is on. On a server with Ragdoll Stuff, its corpses follow the server's setting. |
| Impact Sounds | On | Thuds, splashes, bone clatter. |
| Impact Dust | On | Block dust on hard landings, drops on splashes. |
| Push Dead Bodies | On | Players and living mobs that walk into a body push it along. The body never pushes back, so moving stays vanilla. |
| Body Interactions | On | Look at a body: hold the left mouse button to hold it, press the right one to push it, scroll to bring a held body closer or further. Only you see it move. |
| Body Interactions Guide | On | Shows the controls (LMB Hold, RMB Push, scroll Closer and Further) next to the crosshair while you look at a body or hold one. |
| Body Interactions Outline | On | Draws a white outline around the body you look at or hold. |
| Fight Through Bodies | On | While you are fighting, your clicks go through bodies to the mobs behind them. Stop swinging for a moment to hold or push bodies again. |
| Death Camera | On | While you are dead, the view follows your body's head and slowly circles it. |
| Death Camera Distance | 3.5 blocks | How far the death camera stays from your body. |
| Death Camera Rotation | On | Whether the death camera circles your body or holds its angle. |
| Player Body Until Respawn | On | A player's body stays until they respawn, instead of going after the body lifetime. |

Two more need Physics Bodies on: **Fall Reflexes** (on: arms out in a forward fall, chin tucked in a backward one) and **Explosion Throw** (100%: how hard explosions throw bodies).

The settings screen has these sections down the side:

| Heading | Section | Settings |
|---|---|---|
| Basics | General | Ragdoll Deaths, Player Ragdolls, Hide Death Tint |
| | Performance | Physics Quality, Max Bodies, Max Distance, Body Lifetime |
| | Vanilla Options | a grid of every mob, each moving in its own 3D preview, with a choice of Ragdoll or Vanilla (saved in `excludedEntities`) |
| Bodies | Physics | Physics Bodies, Knees and Elbows, Hit Push, Explosion Throw, Bounce |
| | Animation | Animation Speed, Limb Animation, Fall Reflexes, Leg Kicks |
| | Interactions | Push Dead Bodies, Body Interactions, Body Interactions Guide, Body Interactions Outline, Fight Through Bodies |
| Looks | Gore | Blood, Dismemberment |
| | Arrows | Stuck Arrows on Bodies, Stuck Arrows on Living Mobs, Arrow Sync, Arrows Nail Bodies to Walls |
| | Effects | Impact Sounds, Impact Dust |
| World | Death Camera | Death Camera, Death Camera Distance, Death Camera Rotation, Player Body Until Respawn |
| | Environment | Water Deaths, Sink in Lava, Fall Impact, Thrown Riders |

With [Ragdoll Stuff](https://github.com/Frostfleee/Ragdoll-Stuff) installed too, both mods share this screen, whichever one you open it from. Its Player Corpses section comes under Bodies, and its Living Ragdolls section under a heading of its own, Living. Body Interactions, Body Interactions Guide and Fight Through Bodies are one switch each, for dead and living bodies, and each mob in the grid has two choices: Death (Ragdoll or Vanilla) and Alive (Ragdoll or Never). *Reset to Defaults* resets both mods.

The settings screen is in 25 languages: English, Brazilian and European Portuguese, Spanish (Spain, and one Latin American text for Mexico, Argentina, Chile, Uruguay and Venezuela), French, German, Italian, Dutch, Polish, Czech, Russian, Ukrainian, Turkish, Simplified Chinese, Traditional Chinese (Taiwan and Hong Kong), Japanese, Korean, Indonesian and Vietnamese. No native speaker has checked the translations yet.

## Compatibility philosophy

- **Visual only.** Deaths, drops, XP, sounds, advancements, scoreboards, game rules and AI are untouched. Nothing is sent over the network, and no entities are created or replaced. The body that lingers after vanilla removal is only drawn on your client.
- **Light physics.** The physics engine is a small one written for this mod in plain Java, with no native libraries. It takes three fixed steps of 1/60 s each tick, never per frame, and drawing blends between the last two. A body at rest falls asleep and costs almost nothing, and in a big crowd the engine lightens its own work. It never lets a body go early: Max Active Ragdolls and Body Lifetime decide how many lie at once. With Physics Bodies off, each body takes one small step per tick instead: one collision sweep (the same one vanilla moves mobs with), a spring per limb, and a few block lookups to keep the body and its limbs out of walls.
- **Narrow hooks.** A few small mixins:
  - after an entity's render state is built,
  - one transform after the living renderer's first `pushPose`,
  - after a model's own `setupAnim`, to rotate joints only for a body that is mid-death,
  - replacing vanilla's 90° death-flip angle only while a ragdoll is active,
  - skipping the vanilla death poof, only for bodies this mod is animating (the mod spawns its own where the body lay),
  - culling a body that's being animated by where it's drawn, not by its hitbox,
  - drawing a burning body's flames where the body is,
  - drawing the arrows stuck in a mob, just before its model's matrices are put away,
  - giving a burnt body's skin layers their burnt textures,
  - noting where each explosion went off, so TNT throws bodies away from the real blast,
  - moving the camera to your body while you are dead, only with Death Camera on.
- **Entity Model Features.** With EMF installed (the mod behind Fresh Animations, AL's packs and other "3D mobs" packs), a body keeps its pack's look: EMF's animations pause on a mob while it is a ragdoll, the body keeps the pose the pack's animations give its model, and each limb is shaped like what the pack draws for it. A limb the pack draws inside another part under a name of its own (Fresh Animations' spider legs) moves with that part. Knees and Elbows does not bend a pack's limbs. EMF is optional and never required.
- **3D Skin Layers.** The raised skin layer stays on players' bodies, and bends with their arms and legs with Knees and Elbows on. The mod is optional and never required.
- **Entity Texture Features.** A mob that shows one of a pack's random texture variants (ETF, or OptiFine's random textures) keeps it when it bleeds and as a body: blood and lava burns are painted on the variant.
- **Graceful fallback.** Mobs whose renderer isn't a standard living renderer (for example GeckoLib models) simply keep the vanilla death. If a renderer throws, ragdolls are turned off for that one entity type for the session, with a single log line, and vanilla takes over.

## Limitations

- Joints are recognised by part names. Modded models with unusual names fall back to a whole-body animation with a limp head.
- Collision is checked along the body's length and at each limb's middle and end, not over every cube, so a corner of a model can still touch a block.
- Collision is approximate. The body is kept out of walls using checks made at the moment of death, and a body resting on the ground doesn't notice blocks that change under it afterward.
- A ragdoll is only built if the mob was rendered while dying. Deaths you can't see stay vanilla.
- Modded mobs with fully custom renderers keep vanilla deaths. Add `excludedEntities` entries for any mob that looks wrong.
- Edits to the config file apply on the next world join; the settings screen applies them immediately.

## Troubleshooting

- **A mod's mob looks wrong:** add its id to `excludedEntities`.
- **"Disabling ragdolls for … after an error" in the log:** that mob's renderer couldn't handle the transform. It now uses the vanilla death for the rest of the session. Please report it with the log.
- **Nothing happens:** check that `enabled` is `true`, and the mob isn't farther away than `maxRenderDistance`.
- **Want the vanilla death for one mob:** pick *Vanilla* for it under *Vanilla Options* (`excludedEntities`).

## Building from source

The ragdolls themselves are in **Frostfleee Library Modules** ([its source](https://github.com/Frostfleee/Frostfleee-Library-Modules)), so build it first: its own `./build-all.sh` puts its jars in `%LOCALAPPDATA%/frostfleeelib-build/library-jars/`, where this build looks for them (each Ragdoll Deaths jar is built against the library jar for the same loader and game versions, and carries it inside). Then:

```bash
./build-all.sh
```

This builds every jar, three per loader (1.20.x, 1.21.x and 26.x, each merged from its game-version groups), into `Desktop/Ragdoll Deaths/Builds/<Loader>/<mod version>/`. `./gradlew build` alone makes the Fabric jar for 26.2–26.3 in `build/libs/`, `./gradlew test` runs the unit tests, and `./gradlew runClient` starts a development client. `./gradlew -p legacy runClient -Pminecraft_version=… -Pcompat=…` does the same for 1.20.x and 1.21.x (see `build-all.sh` for the values). `./selftest-all.sh all` checks every jar group in a real world (see TESTING.md).

How the sources are split:

- `src/main`: everything that doesn't depend on the loader or the game version.
- `src/mc1_21_0`, `src/mc1_21_2`, `src/mc1_21_5`, `src/mc1_21_9`, `src/mc1_21_11`, `src/mc26_1`, `src/mc26_2`: what differs between game versions: `Compat` (calls that moved), `Mobs` (mob classes that moved), `VanillaPoses`, and the mixins whose targets changed. 1.21.2 to 1.21.8 draw a mob straight away instead of submitting it, so their render mixins are different hooks altogether. 1.21 and 1.21.1 have no render states at all: `src/mc1_21_0` carries stand-ins of its own (in `net/minecraft/client/renderer/entity/state`, used only by the mod), filled by `RagdollStates` just before a dying mob is drawn, and `ModelRoots` finds the root part most of its models do not keep.
- `src/fabric`, `src/quilt`, `src/neoforge`, `src/forge`: each loader's entrypoint and metadata. `src/forge_bus6`, `src/forge_bus7class` and `src/forge_bus7` are Forge's client half for its old event bus (before 1.21.6), the new one (1.21.6 to 1.21.8) and the new one with record events (1.21.9 and later); before 1.21.10 the Forge jar also carries MixinExtras (`-Pbundle_mixinextras`). `src/forgelike_*` holds the ghost-body mixin that NeoForge and Forge use in place of Fabric API's extraction event, and for 1.21 an access transformer.
- The root Gradle build makes the Fabric and Quilt jars for 26.x; `legacy/` makes them for 1.20.x and 1.21.x, whose game files are obfuscated and mapped while building; `neoforge/` and `forge/` are separate Gradle builds over the same sources, for the other game versions (`-Pjava_version=21` for 1.20.x and 1.21.x); `forge-legacy/` is the one for Forge 1.20 to 1.20.4 and NeoForge 1.20.1.
