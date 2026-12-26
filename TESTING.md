# Death animation test checklist

Every living mob in Minecraft 26.3, grouped by the animation code it uses. Checked boxes are approved. Vanilla's death poof no longer appears where the mob stood: each body puffs vanilla's death smoke (plus a few silverfish specks) where it actually lay, when it disappears. Shulkers only break into their shulker box particles. Fixing one mob in a group usually fixes the whole group, so test the **first mob of each group carefully** and the rest quickly.

## Setup

1. Run `./gradlew runClient` and create a **Creative, Superflat** world with cheats on.
2. Useful commands:
   - `/tick freeze` freezes time mid-death, so you can fly around the body. `/tick step 1` advances one tick. `/tick unfreeze` resumes.
   - `/kill @e[type=!player]` gives a death with **no direction** (the "crumple" animation).
   - Babies: add `{IsBaby:1b}` to zombie-type mobs, or `{Age:-24000}` to animals.
3. Check `config/ragdolldeaths.json` has `"bodyLifetimeTicks": 100` (Body Lifetime, used with Physics Bodies on and off).

**Automatic screenshots.** `./gradlew runClientGameTest -PvisualTests` opens a fresh flat test world by itself, stages a hit up close, a TNT blast, a fall off a ledge, a burning zombie falling 40 blocks and a body in a flowing channel, then closes. Screenshots land in `build/run/clientGameTest/screenshots`. It's a quick first look before the manual checks below.

**Every loader and game version.** `./selftest-all.sh all` starts the game once per release jar group (Fabric, Quilt, NeoForge and Forge, 1.21 to 26.4.1) with `-Dragdolldeaths.selftest=true`. Each run creates a world, kills sixteen mobs (zombie, skeleton, creeper, spider, cow, shulker, slime, villager, enderman, piglin, horse, wolf, cat, pillager, vindicator, pig) on a stone stage in the sky, carries one more body 90 blocks from where its mob died, kills the player, respawns, takes three screenshots, and prints one line: `PASS` when every mob became a physics body with nothing inside a block, the bodies were drawn, the dead player's body was there and followed by the death camera, it outlasted the body lifetime (Player Body Until Respawn), it was gone after the respawn, and the far-carried body was still drawn. With `EMF=1` in front, it runs with Entity Model Features and resource packs made for it (Fresh Animations, AL's packs) installed, then takes them out again; the release check runs it on Fabric 26.2-26.3 and needs it to pass. `EDGES=1` adds the oldest version of the groups built against a newer one; `./selftest.sh <loader> <-P...>` runs a single one (see `selftest-all.sh` for the values). Quilt runs start the game on the Quilt loader itself (`-PquiltRun`).

**Before calling a version finished:** `./release-check.sh` runs everything above, checks that nothing was left out, builds the release jars and checks them. It must end with `RELEASE CHECK PASSED`. `./release-check.sh --quick` is the fast version without the game.

## Situations

| Code | How to cause it |
|---|---|
| **F** | Hit it from the **front** (it faces you). |
| **B** | Hit it from **behind**. |
| **S** | Hit it from the **side**. |
| **N** | No direction: `/kill`. |
| **Fall** | `/summon <mob> ~ ~30 ~` and let it fall. |
| **W** | Kill it while it's **in water**. |
| **L** | Kill it while it's **in lava**. |
| **Air** | Kill it while it's **flying** (flyers only). |

## 1. Two-legged mobs: test F, B, S, N, Fall, W, L

- [x] Zombie (baby too)
- [x] Husk
- [x] Drowned
- [x] Zombie Villager
- [x] Villager (crossed arms)
- [x] Wandering Trader
- [x] Witch
- [x] Pillager (holding crossbow)
- [x] Vindicator (holding axe)
- [x] Evoker
- [x] Illusioner (`/summon illusioner`)
- [x] Piglin (baby too)
- [x] Piglin Brute
- [x] Zombified Piglin
- [x] Enderman (long limbs)
- [x] Iron Golem (heavy)
- [x] Giant (`/summon giant`, very large)
- [x] Copper Golem
- [x] Frog (F, N, Fall): flips onto its back like the armadillo, arms and legs curled up
- [x] Player in third person (`playerRagdolls` is on by default)
- [ ] Mannequin (`/summon mannequin`, 1.21.9 and later): a body like a player's, never bleeds

## 2. Skeletons, bones scatter: test F, B, S, N, Fall (W and L use the two-legged animation)

- [x] Skeleton (with a helmet on: `/item replace entity @e[type=skeleton,limit=1] armor.head with iron_helmet`)
- [x] Stray
- [x] Wither Skeleton
- [x] Bogged
- [x] Parched

## 3. Special deaths

- [x] Warden (F, N, Fall): kneels, holds the kneel, falls face down with arms stretched forward past its head
- [x] Snow Golem (F, N, W): body melts, pumpkin falls off backward and keeps its shape
- [x] Armadillo (F, N, Fall): flips onto its back, curls up

## 4. Four-legged mobs: test F, B, S, N, Fall, W, L

When hit from the front or back, the body must never tilt nose-up or nose-down, and neither end may sink into the ground. Hit several of the same mob: some should roll left and some right.

In every direction, the body lies flat on its side with nothing under the ground: no head, rump or legs sinking in, no nose- or tail-first tilt. The legs on the ground side should tuck up a little, never point down into the ground. Also kill a sitting wolf, cat and camel, a sleeping fox, a grazing sheep and a rearing horse: each should drop that pose and fall from standing.

- [x] Cow (baby too)
- [x] Mooshroom
- [x] Pig
- [x] Sheep (sheared and unsheared)
- [x] Goat
- [x] Horse (also with a saddle and a rider)
- [x] Donkey (with a chest)
- [x] Mule
- [x] Skeleton Horse
- [x] Zombie Horse
- [x] Llama (with a carpet)
- [x] Trader Llama
- [x] Camel (very tall; also while sitting)
- [x] Camel Husk
- [x] Wolf (also while sitting)
- [x] Cat (also while sitting)
- [x] Ocelot
- [x] Fox (also while sleeping)
- [x] Panda
- [x] Polar Bear
- [x] Hoglin
- [x] Zoglin
- [x] Sniffer (six legs)

## 4b. Creeper and Ravager: test F, B, S, N, Fall, W, L

- [x] Creeper: legs buckle out only a little, body sags, then tips over away from the hit
- [x] Ravager: sinks onto its belly with legs splayed, jaw falls open; the head stays up and never goes into the ground; never rolls

## 5. Spiders: test F, S, N, Fall, W, L

- [x] Spider: flips onto its back, legs curl about 70% (still spread apart), only a faint twitch
- [x] Cave Spider

## 6. Winged mobs: test Air, plus N on the ground

- [x] Bat (wings must go almost still)
- [x] Phantom (wings must go almost still)
- [x] Parrot, flying and sitting (wings must go almost still)
- [x] Bee
- [x] Chicken: F, N, Fall (wings must go almost still)

## 6b. Deaths in mid-air

Two ways to cause it:
- **Knocked off:** stand a mob on a tall pillar (10+ blocks) and kill it so the hit knocks it off.
- **Already falling:** `/summon zombie ~ ~25 ~` and shoot it on the way down.

The body must keep falling with its limbs trailing up, play its death only after it touches the ground, then rest until its Body Lifetime is up (5 s from death by default). Over the void it vanishes after 3 s.

- [x] A two-legged mob (zombie), both ways
- [x] A skeleton (it should only fall apart after landing)
- [x] A four-legged mob (cow or horse)
- [x] A spider
- [x] A creeper
- [x] A slime
- [x] A fall into the void (vanishes after 3 s)
- [x] A short drop of 1 block or less (should die normally, no falling phase)

## 7. Floaters: test Air, plus N on the ground

- [x] Allay (falls and spins down like a bat, wings go still, lies where it lands)
- [x] Vex (falls and spins down like a bat, wings go still, lies where it lands)
- [x] Blaze: F, L, Air (rods slow to a stop, drop one by one and lie flat around it; the head falls, bounces and rolls over onto one face, away from the hit)
- [x] Breeze: F, L, Air (the whirlwind flares, then unwinds and shrinks into the ground; the head drops and lands upright, still facing ahead, no rolling; the three rods fall flat)

## 8. Ghasts: test Air from high up, and over lava in the Nether

- [x] Ghast: falls until it lands, tentacles stream up
- [x] Happy Ghast

## 9. Water mobs: test W, and on land (out of water)

- [x] Cod
- [x] Salmon
- [x] Tropical Fish
- [x] Pufferfish
- [x] Tadpole
- [x] Squid
- [x] Glow Squid
- [x] Dolphin
- [x] Guardian: W, on land (spikes shoot out, tail lashes without coming apart, rolls belly-up as the spikes sink in; on land flops twice and rolls onto its side, away from the hit)
- [x] Elder Guardian: W, on land (same as the guardian, slower and heavier)
- [x] Axolotl
- [x] Turtle (baby too)
- [x] Nautilus: W, on land, baby too (pulls its body into the shell; in water the shell turns its opening up and floats away; on land it rocks and tips onto its side)
- [x] Zombie Nautilus: W, on land (the rotten body slumps half out of the shell and hangs, then the shell behaves like the nautilus)
- [x] Surface timer: kill a fish or a zombie 3+ blocks deep. The body stays until it reaches the surface (or the bottom with Sink), up to 3 s

## 10. Cubes: test F, N, W, L, and splitting sizes

- [x] Slime, big, medium and small (stretch, slump into a puddle, jelly wobble)
- [x] Magma Cube (folds down in three steps)
- [x] Sulfur Cube (like the slime)

## 11. Odd shapes: test F, N

- [x] Shulker on a floor, a wall and a ceiling (with Physics Bodies on: the shell is knocked over and tumbles as a full box, then breaks like a shulker box when its time is up; off: vanishes instantly, doesn't fall, bursts into the same particles as breaking a shulker box; a dyed shulker uses its own color either way)
- [x] Silverfish
- [x] Endermite
- [x] Rabbit
- [x] Strider (also on lava)

## 12. Should stay vanilla (check nothing changed)

- [x] Ender Dragon
- [x] Wither
- [x] Creaking
- [x] Armor Stand

## 13. Settings screen (needs Mod Menu, already in the dev client)

- [x] *Mods → Ragdoll Deaths → Configure* opens, and every tooltip reads well
- [x] *Water Deaths* shows a single label (e.g. `Water Deaths: Float Up`)
- [x] *Animation Speed* at 50% and 200%
- [x] *Bounce* at 0%, and *Hit Push* at 0%
- [x] *Limb Animation* off: whole bodies still fall, limbs stay still
- [x] Typing in *Always Vanilla Death* (e.g. `zombie`) works after *Done*
- [x] *Reset to Defaults* restores everything
- [ ] *Thrown Riders* appears under Environment with a readable tooltip, and turning it off brings back the vanilla rider death
- [ ] There's no *Explosion Launch* toggle and no *May Keep Falling* list any more

## 14. New in 1.1.0: explosions

Use `/summon creeper ~ ~ ~5 {ExplosionRadius:3}` and wait for it to blow up near a group of mobs, or light TNT beside them. Try a mob right next to the blast and one about 4 blocks away.

- [x] Zombie: thrown far away from the blast in a high arc (about 35 blocks right next to it, about 10 at the edge of the blast), falls over in the air (front or back, depending on which way it faced), lands with a bounce and slides to a stop
- [x] The closer mob flies further than the farther one
- [x] TNT (whose source is gone by the time it explodes) still throws bodies away from it, not toward it
- [x] Cow or horse: thrown and lands on its side, nothing sinks into the ground
- [x] Skeleton: thrown, then comes apart on landing
- [x] A mob next to a wall is stopped by the wall, not pushed through it
- [x] Indoors (under a low ceiling): the body hits the ceiling and drops to the floor, never stuck up against it
- [x] A mob blasted off a ledge lands on the floor below and lies there
- [x] Iron Golem or Ravager: thrown noticeably less far than a zombie at the same distance
- [x] A body still in the air after 3 seconds keeps flying until it lands, then vanishes in its puff of smoke where it lay
- [x] Creeper explosion in water: the water death plays (no launch)

## 15. New in 1.1.0: thrown riders

`/summon skeleton_horse ~ ~ ~ {Passengers:[{id:"minecraft:skeleton"}]}`, `/summon spider ~ ~ ~ {Passengers:[{id:"minecraft:skeleton"}]}`, `/summon chicken ~ ~ ~ {Passengers:[{id:"minecraft:zombie",IsBaby:1b}]}`, `/summon ravager ~ ~ ~ {Passengers:[{id:"minecraft:pillager"}]}`

- [x] Skeleton on a skeleton horse: thrown off away from the hit, legs straighten out of the sitting pose, lands with the fall impact and falls apart
- [x] Spider jockey, chicken jockey and ravager rider: the same, each landing beside its mount
- [x] Kill the rider while its mount is walking or galloping: it is carried forward a little as it falls
- [x] Player on a horse (third person): thrown off and lands
- [x] The mount is not affected and keeps moving
- [x] Rider in a boat or minecart (changed in 1.2.1): a zombie in a boat and one in a minecart, killed sitting still and while moving: each becomes a body that slumps out of the seat with the vehicle's momentum, with Thrown Riders on or off
- [x] *Thrown Riders* off: riders keep the vanilla death

## 16. New in 1.1.0: uneven ground and culling

- [x] A zombie killed at the bottom of a staircase, hit so it falls up the stairs: it rests tilted up along the steps, head on a higher step, nothing inside the blocks
- [x] A zombie on a slab edge falling toward a lower block: it drapes down over the edge, at most a moderate angle
- [x] A cow killed beside a 1-block step, falling onto its side against it: the body leans up on the step
- [x] A mob killed on flat ground still lies perfectly flat (no tilt)
- [x] A mob killed in mid-hop on flat ground lies flat, not tipped downward
- [x] Ground changed during a fall: summon a zombie 20 blocks up, place blocks under it while it falls. It lands on the new blocks, not the old floor
- [x] A body thrown or pushed to the edge of the screen no longer vanishes early while you look at it (turn the camera so the mob's original spot is just off screen)

## 17. New in 1.1.0: physics bodies

Run the automatic scenes first: `RAGDOLL_SCENES=<names> ./gradlew runClientGameTest -PvisualTests`. Each scene saves numbered screenshots and logs, for every body, whether it came to rest and whether any part ended inside a block (the test fails if one did). `RAGDOLL_DEBUG=1` adds how each blow was read and the physics time per tick. `RAGDOLL_KNEES=1` turns Knees and Elbows on; `RAGDOLL_LIMP=1` turns Fall Reflexes and Leg Kicks off.

| Scene | What must happen |
|---|---|
| `row1` `row2` | A chest hit knocks the body onto its back about 3 blocks away; a Knockback-strength hit about 7. |
| `row3` `row3b` | An arrow snaps the head back; a Punch-strength arrow throws the body about 8 blocks. |
| `row4` | Killed running: pitches forward and skids. |
| `row5` `row6` `row7` `row8` `row8b` | Off a pillar, against a wall, down stairs, against a fence, over a low wall: never inside a block. |
| `row9` `blast` `tnt` | Creeper and TNT throw bodies away; one behind an obsidian wall barely moves. |
| `row10` | Mace smash: driven down, no pop back up. |
| `row12` | Slides far on blue ice, bounces on slime, hangs in cobweb, sinks into powder snow. |
| `row13` | A second body lands on the first and stays on it. |
| `row14` | A hard-hit skeleton shatters; a plain-hit one falls whole; one dropped 8 blocks breaks on landing. |
| `row15` `row16` | A spider flips and curls; a chicken, parrot and bat shot in the air fall and land. |
| `row17` `specials` | Slime and magma cube tumble and keep their shape; snow golem pumpkin rolls off; blaze and breeze rods drop. |
| `plans1` `plans2` `plans3` | Mobs of many different shapes all fall and rest. |
| `pool` `lavapool` `columns` `water` `charred` | Floats in water and lava, drifts, rises fast over soul sand and slowly over magma, burns where lava touched. |
| `gear` | Armor and a held sword follow the body; a living mob beside it looks normal. |

Clips for the mod page: `RAGDOLL_SCENES=showcase RAGDOLL_CLIPS=<names>` films them at 50 frames a second of game time (names in `showcase()`). Two of them check 1.1.1: `shulker` (shulkers tumble as full boxes and break like shulker boxes when their time is up) and `death-camera` (you die and the view follows your body's head).

On 1.21.x run the same scenes with the `legacy/` build, for example `./gradlew -p legacy runClientGameTest -PvisualTests -Pminecraft_version=1.21.8 -Pfabric_api_version=0.136.1+1.21.8 -Pmodmenu_version=15.0.0 -Pcompat=mc1_21_5 "-Pminecraft_range=>=1.21.5 <1.21.9"` (the values for each group are in `build-all.sh`). Fabric has no client test API before 1.21.4: on 1.21.2 and 1.21.3, and on NeoForge and Forge everywhere, `runClient` with `-Dmixin.debug.verbose=true` (already set) lists every mixin applied as the game starts.

By hand, check what the scenes cannot: the sounds (thud, splash, bone clatter), your own death with Death Camera on, another player's death, and a crowd (64 zombies and TNT) for stutter.

## 18. New: riders, armor in lava, blood, settings

The self-test (`./selftest-all.sh`) checks most of these by itself: a skeleton killed on its skeleton horse, a mannequin, a zombie in lava with a netherite helmet, an iron chestplate and an iron sword, the player walking through a cow's body, and a zombie killed above the build limit.

- [x] Skeleton on a skeleton horse, spider jockey, pillager on a ravager, player on a horse: each rider is a physics body that leaves the seat with the mount's momentum, pushed away from the blow, and tumbles off
- [x] A zombie in iron armor holding an iron sword knocked into lava: the armor is burnt only where it was under the lava, the sword is burnt black once its hand went in
- [x] The same with netherite armor and a netherite sword: they keep their look
- [x] Horse armor and a llama carpet in lava burn the same way
- [x] *Push Dead Bodies* (on by default): walk into a resting body and it slides along in front of you; a mob walking into one pushes it too; you walk exactly as without the mod. Off: bodies stay put
- [x] Above the build limit: on a superflat world, `/tp @p ~ ~380 ~` and kill a mob up there, then die yourself: both bodies fall to the ground (they used to freeze, shake and vanish)
- [x] NeoForge 26.2 and 26.3: no warning about the mod at startup
- [x] Settings screen: *Body Lifetime* is in General (one slider, 1 to 60 s, 5 s by default); there is no *Physics Body Lifetime*; a *Beta* section after Physics holds *Blood (Beta)*; *Death Camera* is on after *Reset to Defaults*
- [x] *Body Lifetime* at 2 s, with Physics Bodies on and then off: bodies vanish about 2 s after death both ways
- [x] *Blood (Beta)* off (the default): no blood anywhere
- [x] *Blood (Beta)* on: a zombie hit hard sprays from where it was hit, drips for about two seconds, splatters on a hard landing; a skeleton, iron golem, slime, blaze and mannequin never bleed; nothing bleeds in lava

## 19. New in 1.2.0

The self-test (`./selftest-all.sh`) checks most of this by itself: three arrows in every mob, drawn once it is dead and on the living only with the setting on, a horse with white markings killed in lava, and a zombie with knees and elbows falling onto stone. For a close look, `RAGDOLL_SCENES=knees,arrows,markings ./gradlew runClientGameTest -PvisualTests`.

- [x] Shoot a zombie, a cow and a spider dead: the arrows stay in the bodies, follow the part they are in as the body falls, and go when the body vanishes
- [x] *Stuck Arrows on Bodies* off: no arrows on bodies, and *Stuck Arrows on Living Mobs* has no effect
- [x] *Stuck Arrows on Living Mobs* on: a mob you shot shows its arrows while alive; they drop out one by one, as on players
- [x] Players keep the game's own stuck arrows, with no second set on top
- [x] *Knees and Elbows* is in the Physics section, without "(Beta)", and off after *Reset to Defaults*
- [x] With it on, a zombie, a villager with free arms (a pillager) and a player: knees fold backward only, elbows forward only, never past about 89 degrees and never the wrong way
- [x] From every side, at every bend: no gap at a knee or elbow, and no way to see inside a limb. Armor on the limb too
- [x] A skeleton with it on still breaks apart
- [x] A player with arrows in them, with it on: sleeves and trouser legs bend with the limb, and an arrow in a shin or forearm follows it
- [x] On 1.21 and 1.21.1, a zombie's hat stays on its head, and a player's sleeves, jacket and trouser legs stay on their limbs, with or without it
- [x] In lava: a horse with white markings, a villager, a drowned, a stray, a sheep, a slime, a wolf with a collar and a tropical fish all burn on their second skin too, only where lava touched them

## 20. New in 1.2.1

The self-test (`./selftest-all.sh`) checks most of this by itself, with Blood on for its run: a zombie villager in a boat and a drowned in a minecart become bodies, a husk wearing an elytra has its wings carried by its body, a sulfur cube holding a gold block has the block carried (26.2 and 26.3), the skeleton on the stage breaks apart on landing and one killed in the air over the void lets its bones go, blood drops, ground stains, blood on bodies and on a hurt cow are all drawn, and the settings screen opens. It does not look at the pictures: the points below are checked by eye.

**Skeletons**
- [x] A skeleton hit hard (a sword with Knockback, a sprint hit, an explosion): it breaks apart at once and the bones scatter
- [x] A skeleton killed gently (`/kill`, poison, a light hit): it falls whole, then breaks apart where it lands
- [x] A skeleton killed over the void, and one killed in deep water: after about 1.5 seconds its bones come apart where they are, without being thrown, and drift or sink on their own
- [x] There is no *Skeletons Break Apart* setting

**Boats and minecarts:** see section 15.

**Elytra and sulfur cubes**
- [x] A player, a zombie and a piglin wearing an elytra, killed from the front, the back and with an explosion: the wings stay on the body's back as it falls, tumbles and lies down. A cape still follows as before
- [x] 26.2 and 26.3: a sulfur cube that has swallowed a block (give it one, or `item replace entity @e[type=sulfur_cube,limit=1,sort=nearest] armor.body with minecraft:gold_block`), killed: the block turns and falls with the cube and stays inside it. One holding a mob head too

**Blood** (turn it on first)
- [x] It is named *Blood*, without "(Beta)", in General, off after *Reset to Defaults*; there is no Beta section
- [x] A zombie hit hard: round red drops spray out from where it was struck, with a little fine mist; drops falling on the ground leave small stains
- [x] The body drips for a few seconds; once it lies still a pool spreads under the wound, in two or three steps
- [x] A hard landing (a fall, an explosion) splatters drops and leaves a stain where it hit
- [x] Stains lie flat on the block, do not flicker where they overlap, and fade away after about half a minute; none form on water or lava, and none float in the air
- [x] The dead body has blood on its skin around the wound and in a few other places; it goes into lava and burns over the blood
- [x] Living mobs: hit a cow, a villager and a zombie a few times without killing them. Blood shows on them, more as their health drops (below three quarters, half and a quarter), and goes when they heal. Several of the same mob do not all look alike. The blood they had stays when they die
- [x] A skeleton, an iron golem, a slime, a blaze, an allay and a mannequin never bleed, alive or dead; nothing bleeds in lava
- [x] Blood off: no drops, stains or blood on any mob, alive or dead

**Settings screen**
- [x] The layout, two to a row: General (Ragdoll Deaths, Player Ragdolls / Body Lifetime, Animation Speed / Max Distance, Max Bodies / Hide Death Tint, Blood / Stuck Arrows on Bodies, Stuck Arrows on Living Mobs), Physics (Physics Bodies, Physics Quality / Knees and Elbows, Impact Sounds / Impact Dust, Push Dead Bodies / Death Camera, Death Camera Distance / Death Camera Rotation, Player Body Until Respawn), Motion (Hit Push, Fall Reflexes / Explosion Throw, Bounce / Limb Animation, Leg Kicks), Environment (Water Deaths, Sink in Lava / Fall Impact, Thrown Riders), then Always Vanilla Death full width, then Reset to Defaults and Done
- [x] No *Max Physics Bodies*, *Dying Muscles* or *Skeletons Break Apart*; *Death Camera Circling* reads *Death Camera Rotation*
- [x] *Max Bodies* at 4: kill ten mobs at once; at most four bodies, the rest the vanilla death
- [x] A settings file from 1.2.0 (with `maxBodies`, `muscleSeconds` and `skeletonsBreak` in it) loads with its other settings kept, and those three are gone from the file after *Done*
- [x] Bodies go limp at once: no bracing or reaching after death, but Fall Reflexes and Leg Kicks still work
- [x] Switch the game to each of the 25 languages: every setting has a name and tooltip, nothing overflows its button

## 21. New in 1.2.2-beta

The ragdolls moved into Frostfleee Library Modules, nested inside the Ragdoll Deaths jar. The self-test (`./selftest-all.sh`) runs everything above through the library, on every loader and game version; it does not look at the pictures, and it does not install the release jars in a real game.

- [x] Each release jar on its own in a fresh `mods` folder (with Fabric API on Fabric and Quilt): the game starts, Mod Menu (Fabric, Quilt) or the mods list (NeoForge, Forge) shows Ragdoll Deaths with Frostfleee Library Modules under it, and a killed zombie becomes a body
- [x] Ragdoll Deaths and Ragdoll Stuff installed together, in single player: one body per death, never two; the settings of Ragdoll Deaths (Blood, Stuck Arrows) still show on the bodies Ragdoll Stuff runs
- [x] An old `config/ragdolldeaths.json` from 1.2.1 loads with its settings kept
- [x] TNT next to a few bodies lying on the ground: they are thrown away from it; a wind charge fired at a body lifts and throws it
- [x] A piston facing a lying body, then powered: the body is pushed along with the piston's head (the self-test also fires one while the game is frozen for 0.6 seconds)
- [x] Bodies in flowing water are carried along; over a magma block's bubble column they are pulled down
- [x] Many deaths at once on a busy server (`/summon` 40 zombies, `/kill @e[type=zombie]`, ideally on a dedicated server with a slow tick): no body jumps back to where its zombie died and falls over a second time (the self-test fails if a dying mob is ever given a second body)
- [x] With Iris (Oculus on Forge) and a shader pack with shadows (Complementary, BSL, Sildur's, MakeUp Ultra Fast), NeoForge 1.21.1 and one 26.x version: a cow killed with an axe falls where it stood, is not thrown away, and its shadow lies under the body (GitHub issue 5; the self-test has no shader mod, so only a unit test checks this)
- [x] A zombie wearing an elytra killed against a wall: the wings stay out of the wall and the ground, and the arms and legs do not pass through them
- [x] A body lying with its legs crossed: one leg never passes through the other
- [x] Creepers killed while standing against a wall, in an inside corner, beside a fence and on a one-block ledge, with no blow (`/kill`) and with a sword hit (GitHub issue 4): each body falls or leans and then lies still within a few seconds; the head never keeps turning round on a body that stayed upright, and no part ends inside a block (the unit test `CreeperTerrainTest` throws 512 creeper bodies at those four and checks the same)

**Body interactions (hold and push bodies).** The self-test looks at a lying body from two blocks away and checks that it is outlined, that pressing the left mouse button (through the game's own press) holds it, that it is carried as the player turns, that letting go drops it, and that the right mouse button shoves it. Then, with a reach of 12 (the entity interaction range attribute), it holds the body from about 9.5 blocks above it (further than the old limit of 8) and checks that it stays held at that distance; that the guide lists 2 controls while looking and 4 while holding; that the held body is still outlined in third person; that the scroll wheel (through the game's own scroll) moves it 0.5 blocks a notch, down to 1 block and up to the reach, without changing the hotbar slot; that the right mouse button while holding lets go, shoves the body on and swings the arm, and that the server saw the swing; and that the guide hides when Body Interactions Guide is off.
- [x] Look at a body: a thin white outline along its edge, and right of the crosshair two key caps, "LMB Hold" and "RMB Push", at every GUI scale; look away and they go
- [x] Hold a body: the guide shows four rows (LMB Hold lit, RMB Push, SCRL ↑ Closer, SCRL ↓ Further); the key caps line up and read clearly on a bright sky and on snow
- [x] With a longer reach (`/attribute @s minecraft:entity_interaction_range base set 10`, or `minecraft:player.entity_interaction_range` on 1.21 and 1.21.1, or a mod or weapon that adds reach): a body 9 blocks away is outlined, held at that distance, and scrolled out to 10 blocks at most; set it back to 3 while holding and the body comes in to 3 blocks
- [x] Holding a body, scroll the wheel: up brings it closer, down sends it further, from 1 block to your reach, and the hotbar slot never changes; let go and the wheel changes slots again
- [x] Holding a body, press F5 for third person (both views) and turn quickly: the outline stays on the body all the time it is held, also when the body lags behind the turn
- [x] Holding a body, press the right mouse button: the body is let go and shoved; your arm swings in first and third person, and a second player on a server (any server, the mod is only needed on your side) sees your arm swing
- [x] Body Interactions Guide off: no key caps, the outline still shows and holding still works
- [ ] Body Interactions Outline off: no outline on the body looked at or held, the key caps still show and holding still works; the self-test checks the held body
- [x] An old `config/ragdolldeaths.json` from 1.2.1 with `"handleBodies": false`: Body Interactions comes up off, and the file is saved with `"bodyInteractions": false`
- [x] Hold the left mouse button on a body and walk: it hangs in front of you and follows; let go and it drops. Nothing is mined or hit while you hold it
- [x] Hold a body by its torso, then by a hand and by a foot, and turn on the spot: held by the torso it swings round with you; by a limb it comes along, trailing behind the limb as a body dragged by an arm or a leg does
- [x] The right mouse button on a body shoves it the way you look; a living mob standing in front of the body is hit, not the body
- [x] Body Interactions off: no outline, no guide, and the mouse buttons and the scroll wheel hit, use and change slots as usual

**On a server.** Ragdoll Deaths can now be installed on a dedicated server (it does nothing there but turn on Ragdoll Stuff's death bodies).
- [ ] A dedicated server with Ragdoll Deaths only (Fabric, NeoForge, Forge): it starts without errors, and players with and without the mod can join

## 22. New in 1.2.2

With Ragdoll Stuff, the bodies its server runs follow only Ragdoll Deaths' settings. Ragdoll Stuff's self-test checks some of this with Ragdoll Deaths installed (a mob Ragdoll Deaths leaves out gets no corpse, one Ragdoll Stuff switched off still does, the guide on a corpse follows Ragdoll Deaths' switch, a corpse's parts meet at their joints).

- [x] Ragdoll Deaths and Ragdoll Stuff, single player, Knees and Elbows on: a zombie killed with a sword falls with its legs bending at the knees and no gap between the legs and the torso; off: whole legs, no gap either
- [x] Same, a skeleton killed with a sword: it falls whole and comes apart where it lands; hit with a Knockback II sword: it shatters at once
- [x] Same, Hit Strength at 0: a killed zombie only slumps; Explosion Strength at 2: TNT throws bodies about twice as far
- [x] Same, Body Lifetime 1 s: bodies go after a second; Max Active Ragdolls 4 and ten kills: at most four bodies
- [x] Same, Push Bodies off: walking into a body does not move it; Body Interactions off: a body cannot be held or pushed (a living ragdoll still can, by Ragdoll Stuff's own switch)
- [x] Dedicated server with both mods: `config/ragdolldeaths.json` appears on its first start; `bodyLifetimeTicks` 40 and a restart: corpses go after two seconds
- [x] Ragdoll Stuff 1.0.0 with Ragdoll Deaths 1.2.2-beta: the game refuses to start and asks for Ragdoll Deaths 1.2.2
- [x] Knees and Elbows on, Physics Quality Low (two substeps, as when the game is busy): ten zombies dropped from 4 blocks; none comes to rest with a knee or an elbow bent far past its stop or the wrong way

## 24. New in 1.2.4

- [ ] Controls lists "Turn Ragdoll Deaths On/Off" under Ragdoll Deaths, without a key. Bind one: each press shows "Ragdoll Deaths: OFF" or "ON" above the hotbar, mobs die the game's own way while it is off, and the state is kept after a restart
- [ ] The small button beside a switch: a white plus without a key. Click it: it goes down a pixel, green, with three dots lighting up in turn; press K and it shows K. Click it and press Escape: the plus again. A long name (Left Shift) makes the button wider. A mouse button can be picked too
- [ ] The Keybinds section lists every switch under its own section, with *Press a key* while it waits; a key picked there shows beside the switch, and in the game's Controls under Ragdoll Deaths, and the other way round, also after a restart
- [ ] Pick P: the key is red with "Also used by:" and the game's Social Interactions key (Other Players on 26.4) under the name. The arrow puts one key back, *Reset Keybinds* all of them
- [ ] In a world, the key of Blood shows "Blood: OFF" or "ON" above the hotbar and the settings screen shows the same; the key of Arrow Sync turns Arrows Nail Bodies to Walls off with it
- [ ] Fight Through Bodies off: a click on a body in a fight holds it
- [ ] At a mob grinder with Body Interactions on (GitHub issue 14): hit one mob after another with a sword, then an axe: no swing picks up a body, and a shield goes up with a body in front of you. Stop for about a second: the body looked at is outlined and can be held

Ghasts and arrows (GitHub issues 16 and 17). The self-test kills a ghast above the build limit and needs it to have sunk a block or two 24 ticks later (`ghast sank slowly`), and shoots a husk standing more than half a block in front of a wall, with knees and elbows and blood on: it must be at the wall, its nailed part still, the arrow drawn in the wall and blood on it (`arrow nailed a body to a wall`); a pig must push the rest of it, a second one shot with Dismemberment on must leave only its nailed part up, and both must fall, and the blood go, when the wall is taken away (`nailed bodies can be pushed, cut and freed`); that arrow must be drawn where its flight met the body (`an arrow stays where it hit`). It does not look at them:

- [ ] A ghast killed high over the Nether: it hangs a moment, sinks, sways and rocks from side to side, then drops; the same with Physics Bodies off
- [ ] Skeletons and zombies shot with a bow drawn all the way while they stand against a wall: now and then one hangs from the wall by the part the arrow hit, and swings. Break the block, or take hold of the body: it falls
- [ ] A mob shot dead in the open, or with a bow drawn only a little: it falls as before
- [ ] Stuck Arrows on Living Mobs on: shoot a cow in the head, a leg and the body, from the front, side and above. Each arrow stays where it went in, pointing the way it flew, while the cow walks and on its body
- [ ] Shoot a player (or yourself, seen with F5): the same
- [ ] With Iris and a shader pack on: the arrows sit in the same places

Mods that make client worlds of their own (GitHub issue 18): on NeoForge 1.21.1 with Sable and Cyclops Core, join a server: the game gets in, and bodies stay when Sable's contraptions are about.

3D Skin Layers and Sodium (GitHub issue 13). `LAYERS=1 SODIUM=1 ./selftest-all.sh fabric 26.2-26.3` (and `1.21-1.21.1`, where 3D Skin Layers draws another way) runs the self-test with both mods and skins that have a full second layer, and fails unless the raised pixels follow the dead player's knees and elbows (`3D skin layers bend`). It does not look at the pictures; with `RAGDOLL_LOOK=1` the same command takes seven of them, close by the player's own body:

- [ ] With 3D Skin Layers and Sodium, Knees and Elbows on, your own skin: die a few times. The raised layer bends with each arm and leg, with no bare or doubled pieces at the knees and elbows
- [ ] The same with Iris and a shader pack on
- [ ] Knees and Elbows off: the body looks as it does alive
- [ ] With Sodium and Blood on: a villager, a skeleton, a pillager and a cow hit a few times and killed keep their own skin, with the blood where they were hit; the same for one that died in lava

Minecraft 1.20 to 1.20.6. `jartest/jartest.sh` of Frostfleee Library Modules installs a loader as a player does, puts only the finished jars in its `mods` folder and runs the self-test on each game version. It does not look at the pictures, and it does not use other mods:

- [ ] 1.20.1 on Forge and on Fabric, in a modpack you play: kill a zombie, a cow and a villager. Bodies fall, look right and bleed with Blood on
- [ ] The settings screen on 1.20.1 and 1.20.4: names and tooltips fit, and changes are kept after a restart

Ragdoll Settings with both mods installed (Ragdoll Stuff's self-test opens it with Ragdoll Deaths and alone, counts its sections and clicks both choices of a mob):

- [ ] It opens from either mod's *Config*, titled *Ragdoll Settings*, with 14 sections under Basics, Bodies, Living, Looks, World and Controls
- [ ] Body Interactions, its Guide and Fight Through Bodies are there once; after *Done*, `ragdolldeaths.json` and `ragdollstuff.json` both have the new value
- [ ] Each mob in Vanilla Options has a Death choice and an Alive choice; each is kept after a restart, in `excludedEntities` and `disabledMobs`
- [ ] *Reset to Defaults* then *Done* resets both files
- [ ] With only one of the mods, the same screen has that mod's sections alone: 12 for Ragdoll Deaths, 4 for Ragdoll Stuff
- [ ] In a small window the sections down the side scroll with the wheel and with their own scrollbar, and keep their size

The settings screen. The self-test opens it and needs it in its own look, not the game's plain list (`settings screen opens in its own look and answers clicks`); it clicks a section and a switch and presses keys; `RAGDOLL_SETTINGS_PICTURE=n` saves a screenshot of its nth section in `run/screenshots` (3 is Vanilla Options). A section that comes up empty fails the check.

- [ ] *Mods → Ragdoll Deaths → Configure* on 1.20.1, 1.21.1, 1.21.8, 1.21.11 and 26.x: sections down the side with their icons, under Basics, Bodies, Looks and World, the General section open, each setting's text under its name, nothing cut off or overlapping
- [ ] Click each section: the grey row glides to it. Scroll *Vanilla Options* with the wheel, the list glides without steps and the mobs stay in their cards; drag the bar, the list follows at once
- [ ] Hover sections, settings, choices, cards and buttons: each lights up and goes out in 0.15 s
- [ ] Type `blood` in the search box: Blood and the other matches show under their section names; a word that matches nothing says so; clear it to get the sections back
- [ ] Flip a switch, drag a slider, pick a choice: each changes at once, its name turns italic with an arrow after it; the arrow puts it back. Under a mob in Vanilla Options the name slides to the left as its arrow comes, the two in the middle together, and back again; *Reset General* puts the whole section back
- [ ] *Vanilla Options*: every mob has a card, the same size in its box and centred, with all its parts, playing its idle animation and looking at the mouse as your player does in the inventory; mods' mobs come after Minecraft's under their mod's name; pick *Vanilla* for a zombie, *Done*, and it dies the vanilla way
- [ ] *Vanilla Options* from the main menu, with no world open: the cards show the living mobs, which look at the mouse; then join a world and open it again
- [ ] Search `zom`: the matching mobs show as cards
- [ ] From the title screen, before joining any world: open the settings through Mod Menu, look through the tabs and search `zom`; each mob found is shown alive. The self-test makes every mob of the game there
- [ ] On 1.20.6, in a world made with the 1.21 experiment on, the grid also has the Breeze and the Bogged; in a normal
  world and from the title screen it has neither.
- [ ] Switches, choices, sliders and the section highlight glide from one place to the next
- [ ] Shoot a zombie half a block in front of a wall, against it: it slides to the wall, smoothly and not at once, and looks pinned there; the arrow and the part it is in stay still
- [ ] Walk into the body hanging there with *Push Dead Bodies* on: the rest of it swings away, the nailed part stays
- [ ] The same with *Knees and Elbows*, *Dismemberment* and *Blood* on, one by one and together
- [ ] Blood on: drops hit a wall next to a mob and leave stains on it; break the block and its stains go at once
- [ ] Blood on: kill mobs at the edge of a block, next to a higher one, on stairs, slabs, soul sand and thin snow. The pool folds down and up the sides, nothing hangs in the air or goes under a block. Break or place a block beside a pool: it takes the new shape. The self-test checks one stain at an edge, and `StainWrapTest` many among random blocks
- [ ] In the search box and in every other text box of the settings: Left and Right, with Ctrl by words, with Shift selecting; Home, End, Ctrl+A, Ctrl+C, Ctrl+X, Ctrl+V, Delete, Ctrl+Backspace; drag the mouse over the text; two quick clicks select a word
- [ ] The mouse in the settings, on 1.20.1, 1.21.1 and 26.x: a hand over buttons, sections, switches, choices and the arrow beside a changed name; arrows left and right over a slider and up and down over both scrollbars, and for as long as one is held; a beam over text boxes; the arrow is back once the settings are closed
- [ ] Pick another choice, in a row such as Low / Medium / High and under a mob: the new one goes down a pixel and turns green while the one before comes up and turns grey, both smoothly
- [ ] Walk, and in Creative fly, into a body nailed high up with its feet off the ground: what hangs swings away from you, with Ragdoll Deaths alone and with Ragdoll Stuff too
- [ ] Settings on 26.3 and newer: click the search box and type; the list follows what you type
- [ ] *Arrow Sync* off: *Arrows Nail Bodies to Walls* slides to off by itself; turn that one on, and *Arrow Sync* slides back on too
- [ ] Keyboard only: Tab and the arrows move between settings, Enter or Space flips a switch, Left and Right change sliders and choices
- [ ] *Done* saves: reopen the screen and restart the game, the changes are there
- [ ] GUI scale 1 to 4 and a small window: it fits, and on a small one the side column gets narrower
- [ ] Switch the game to a few of the 25 languages (Russian, Japanese, German): nothing runs out of its box
- [ ] With Sodium (Embeddium on Forge) and Iris (Oculus on Forge) on 1.20.1: bodies are drawn, with their shadow

## 23. New in 1.2.3

Resource packs made for Entity Model Features (GitHub issue 9). `EMF=1 ./selftest-all.sh fabric 26.2-26.3` runs the self-test with EMF, ETF, Fresh Animations and AL's packs, and checks that every part of every pack-model body draws something where its physics is (a problem such as `pig right_front_leg drawn ... from its body` or `creeper head draws nothing` fails it). It does not look at the pictures:

- [ ] With Fresh Animations (and EMF, ETF) on Fabric 26.3: kill a creeper, a pig, a cow, a wolf, a horse, a villager and an enderman. Each body falls in one piece looking like the pack's model: legs below the body, never inside it; the head moves as the head, not stuck to the body
- [ ] A Fresh Animations spider falls as one stiff piece with its legs on (its legs are not simulated with this pack)
- [ ] Kill a few cows with Fresh Animations: each lies flat on its side or its belly and goes still, never propped up on its legs and twitching
- [ ] With AL's Spiders: a spider named Crab and one named Scorpion (name tags) each fall with the body drawn where it lies, the scorpion's stinger moving with its tail
- [ ] A Fresh Animations blaze comes apart into its head and twelve rods, each held, outlined and gone in a puff on its own, each rod lying where it is drawn; a skeleton's arrows stay in its quiver
- [ ] A saddled pig with Fresh Animations: the saddle stays on its body
- [ ] GitHub issue 7: with VulkanMod and Fresh Animations on Fabric 26.1.2, bodies do not flicker

  Checked by the gate too, not proven by it: `VULKAN=1 EMF=1 ./selftest-all.sh fabric 26.1.x` runs VulkanMod (downloaded
  by `selftest-vulkan.py`) with Fresh Animations, windowed on the second monitor (`test-window-guard.ps1 -SecondMonitor`,
  never focused). After the result it lays five bodies in front of the camera, freezes the world, and holds still for
  three seconds while `test-screen-capture.ps1` takes the desktop; `selftest-flicker.py` fails the run if a body shows
  on some frames and not others (over 0.5% of the screen). Every run also fails if a body in plain view goes undrawn in
  more than 1% of its frames. On 2026-12-11 neither found any flicker (VulkanMod 0.6.8, EMF 3.3.16, ETF 7.2.9, Fresh
  Animations 1.11.2): the report was not reproduced, so this hand check stays.

- [ ] 26.1 and later: fly fast through new land for a few minutes (Elytra, or spectator mode at high speed); the game
  never crashes with "moonPhase" is null. That is a bug in Minecraft itself (a value read twice while the server clears
  it), which crashed the self-test once on Fabric 26.1.2; the mod now reads it once (`EnvironmentAttributeSafeReadMixin`),
  and the self-test fails where the game has the class but the guard never ran.

Texture variants (GitHub issue 11). AL's Zombies, in the same run, gives zombies OptiFine random textures (`optifine/mob/zombie/zombie2.png` to `zombie45.png`) that ETF shows. The self-test needs at least one body showing a variant, and every such body painted from it (`texture variants (Entity Texture Features): bodies painted from their variant [...]` in the log); a body drawn with the game's texture instead is a problem.

- [ ] With ETF and AL's Zombies on Fabric 26.3: hit a zombie that wears one of the pack's skins until it bleeds, then kill it. It keeps the same skin, bloody, alive and as a body
- [ ] The same with a skeleton (no blood): its skin stays as it was

The red death tint on layers (GitHub issue 10). On 1.21 and 1.21.1 every layer of a mob asks for the tint itself; the self-test needs the villager's body to have it taken off more than once a draw (its model and its clothes; `red tint taken off, most draws of one body by kind` in the log).

- [ ] NeoForge 1.21.1, Hide Death Tint on: kill a villager, a sheep and a horse with markings. None of the bodies is red, clothes, wool and markings included

Dismemberment. The self-test kills a zombie and a cow with it on (above the build limit, at step 313) and needs each to lose five parts (`dismemberment cuts off heads and limbs`), every cut bleeding. It does not look at them:

- [ ] Turn on Dismemberment and Blood, kill a zombie, a cow, a spider and a player: the head, arms and legs fall off and lie loose, blood sprays from each cut and drips from both sides, and the parts stay until the body goes
- [ ] With Knees and Elbows on too, a whole limb comes off in one piece and does not bend (Knees and Elbows has no effect with Dismemberment; the self-test needs no hinges on the cut zombie and cow)
- [ ] Hold a cut-off arm, a skeleton's bone, a blaze rod and a breeze piece with Body Interactions, swing round, then push one: no other part moves
- [ ] Dismemberment on, kill a zombie, carry its torso 20 blocks away, walk back: the head, arms and legs can each be held, carried and pushed. The same with a skeleton, a blaze and a breeze (Dismemberment on or off). The self-test does this with every piece (`loose parts each a thing of their own`)
- [ ] Looking at or holding one loose part outlines only that part; a whole body (Dismemberment off, a zombie) is still outlined whole
- [ ] When such a body's time is up, every part goes in a puff of its own, small ones at the arms and legs; one bone thrown into lava sinks and goes alone
- [ ] Look at one loose part with the rest of the body behind you (1.21.9 and later): no outlines float in the sky
- [ ] The limbs that came off flop and come to rest within a second; none spins, whips at its knee or elbow, or rolls away
- [ ] Bodies falling about 60 blocks onto stone and a hillside: no arm, leg or head is seen inside the ground as they land
- [ ] A skeleton, a snow golem and a blaze still come apart their own way
- [ ] Dismemberment off: nothing comes off
- [ ] With Ragdoll Stuff on a server with Ragdoll Deaths' Dismemberment on: a corpse loses its limbs for every player, and a player with Blood on sees the cuts bleed

Blood on repeated limbs. A cow's four legs (and a spider's eight) share one patch of the texture, so blood on one leg used to show on all of them. The self-test needs the cut cow's legs each to have their own skin, bleeding their own way (`each repeated limb has its own blood`). It does not look at them:

- [ ] Blood on: kill a cow, a spider, a horse and a wolf; each leg has its own splotches, not the same ones on every leg
- [ ] A cow that dies with one leg in lava: only that leg is burnt
- [ ] Nothing else changed: living cows and spiders look normal next to the bodies, a dead spider's eyes stay on its head, a dead villager's clothes and a horse's markings sit right, and a charged creeper's swirl still covers it
- [ ] With Knees and Elbows on too, and on a 1.21.1 and a 1.21.4 jar
- [ ] With Fresh Animations on Fabric 26.3: a dead cow's and a horse's legs each have their own splotches too, and the pack's models still look right

The 1.2.2 leftovers. The self-test checks the knee zombie's knees every tick from its death (the landing too), its piston pushes and its 20-body kill. By hand:

- [ ] Knees and Elbows on: drop zombies and players from 4 to 10 blocks; no knee or elbow bends backwards or past its stop as they land
- [ ] Kill 60 mobs at once: no body vanishes before its Body Lifetime (or before Max Active Ragdolls makes room), and the game stays smooth
- [ ] Pistons firing into bodies: each body is pushed clear, none is left stuck in the piston's head

Fabric API inside the Fabric and Quilt jars, the modules made for each game version (the library's `nested-fabric-api.gradle`). The Quilt runs of the self-test have no Fabric API or Mod Menu, only the modules the jar carries for that game version, on the newest (`./selftest-all.sh quilt`) and the oldest (`EDGES=1 ./selftest-all.sh quilt edge`) version of each group; they need the mod's own translations loaded (`own translations loaded`) and blood drawn.

- [ ] Each Fabric and each Quilt release jar alone in a fresh `mods` folder, no Fabric API: the game starts, the settings (with Mod Menu added) show their names, not keys, and a killed zombie bleeds drops and stains
- [ ] The same on the oldest game version each jar covers (1.21, 1.21.2, 1.21.5, 1.21.9, 26.1, 26.2)
- [ ] With the newest Fabric API for that game version next to it, on Fabric and on Quilt: the same, and the log shows no module refused or loaded twice
- [ ] Quilt 1.21 with the Quilted Fabric API (11.0.0-alpha.3) next to it: the game starts and bodies bleed

Burning bodies. The self-test's corpse fire check (`corpses burn until water and catch fire`) needs a pig that died burning put out by water, a cow lit by fire, a sheep by lava, and the player's own body burning after dying on fire. By hand:

- [ ] Kill a zombie with Fire Aspect: its body keeps burning; push it into water: the flames go out with a hiss
- [ ] Rain on a burning body puts it out; a body pushed into lava or into fire catches fire
- [ ] Die burning: your own body keeps burning while you watch it

Bodies hit hard (`PhysicsWorld.projectSwing`). `BlastSettleTest` throws 600 lying zombies, cows and skeletons each with a blast: no zombie or cow may end with a limb folded past its stop. The self-test fails when one body keeps shaking, or on more than eight jolts in a game (limbs of one body jolting in one tick, as on landing, count once), and its result says how many there were. By hand:

- [ ] Blow up lying zombies, skeletons and cows with TNT, ten or more at a time, several times: every body goes still within a few seconds, no leg stays folded through its body, and none jumps or climbs a wall as a leg swings back out (a whole skeleton balanced on its head may still swing a leg now and then)

## Reporting

One line per problem is enough:

```
Mob - situation - what looks wrong
e.g.  Llama - S - neck bends backward into the body
      Bee - Air - wings keep flapping after landing
      Zombie - F - looks good
```
