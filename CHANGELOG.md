# Changelog

## 1.2.4

### New
- **A new settings screen.** Twelve sections down the side, each with its icon, under Basics, Bodies, Looks, World and Controls, smooth scrolling, a search box, each setting with what it does written under it, switches, sliders and choice buttons that move, press down and light up smoothly, a mouse cursor that shows what can be clicked, dragged or typed in, the name of every setting you changed in italics with an arrow that puts it back, and a button that resets the section you are in. The same on every loader and game version.
- **Ragdoll Settings, one screen for both mods.** With Ragdoll Stuff 1.0.2 installed too, opening either mod's settings shows the sections of both. Body Interactions, Body Interactions Guide and Fight Through Bodies are one switch each, which sets both mods, and each mob in the grid has a Death choice and an Alive choice.
- **Vanilla Options**, in the new settings screen: a grid of every mob in the game and in your mods, each moving in its own 3D preview and looking at your mouse, with two choices, Ragdoll or Vanilla. Mobs from mods are grouped under their mod's name, and the search box finds mobs too. The picks are kept in `excludedEntities`.
- **Arrow Sync** (Arrows settings, on by default): an arrow stays exactly where it hit, on the living mob (with Stuck Arrows on Living Mobs on) and on its body. A player's arrows stay where they hit too.
- **Minecraft 26.4 and 26.4.1** on Fabric, NeoForge and Forge.
- **Minecraft 1.20 to 1.20.6.** Every version on Fabric and Quilt, 1.20.1 to 1.20.6 on NeoForge, and 1.20 to 1.20.4 and 1.20.6 on Forge (there is no Forge for 1.20.5).
- **Three jars for each loader.** One for 1.20.x, one for 1.21.x and one for 26.x: pick yours by the first part of your game version.
- **A key that turns the mod on and off.** Pick one under Ragdoll Deaths in the game's Controls (none is set at first). It does the same as the Ragdoll Deaths setting, and the new state shows above the hotbar. With the mod off, bodies still lying can't be held or pushed.
- **A key for every switch.** The small button beside a switch picks a key that turns it on and off in the middle of a game, and the Keybinds section lists them all. They are Minecraft's own keys: the game's Controls show and change the same ones, under Ragdoll Deaths. None is set at first, a mouse button works too, and Escape takes the key away. A key something else already uses is shown in red, with what uses it.
- **Fight Through Bodies** (Interactions settings, on by default): while you are fighting, your clicks go through bodies (see below).
- **Arrows can nail a body to a wall** (GitHub issue 17). An arrow that kills a mob standing close to a wall (up to three quarters of a block behind it) nails it there: the body slides along the arrow's way until it touches the wall, the part that was hit stays put with the arrow through it, and the rest hangs from it and swings, until the block is broken or you take hold of the body. Push Dead Bodies moves what hangs. With Knees and Elbows only the half of the limb that was hit is held, and with Dismemberment only that part stays on the wall. With Physics Bodies on. *Arrows Nail Bodies to Walls* turns it on and off. It needs Arrow Sync: turning Arrow Sync off turns it off, and turning it on turns Arrow Sync on. On a server with Ragdoll Stuff, the server's `ragdolldeaths.json` decides both.
- **Blood on walls.** Drops that fly into a wall or a ceiling splash there and leave a stain, and an arrow that nails a body leaves one behind it. Stains go when the block they are on is broken.
- **Blood follows the blocks.** Pools and stains fold over the edge of a block and down its side, and up the side of a higher block next to them. They lie on top of soul sand, mud and thin snow.
- **Body Interactions Outline.** The outline around the body you look at or hold has its own switch, under Body Interactions Guide. On by default.
- **Units in words.** Max Bodies and Body Lifetime show "64 bodies" and "5 seconds".
- **Mobs on the title screen too.** Vanilla Options shows the living mobs when you open the settings from the main menu.
- **Dead ghasts lose their lift slowly** (GitHub issue 16), like a balloon letting its air out: a ghast hangs a moment, then sinks faster and faster, swaying and rocking from side to side like a falling leaf, and drops only near the end.

### Fixed
- **Bodies got in the way of a fight** (GitHub issue 14). In a mob grinder or a crowd, a swing at the next mob picked up the body lying in front of it. While you are fighting, your clicks now go through bodies, right click too, and a hostile mob behind a body is hit. Stop swinging for a moment and you can hold and push bodies again.
- **Players' bodies looked broken with 3D Skin Layers** (GitHub issue 13). With Knees and Elbows on, the raised skin layer stayed straight while the arms and legs inside it bent. It now bends with them.
- **The game crashed at start-up on Forge 1.21.11 and 26.x** with Ragdoll Deaths installed and no other mod that uses mixins. It now starts.
- **Mods that make extra client worlds (Sable) on Forge and NeoForge** (GitHub issue 18). Each of those worlds cleared every body lying around, and Ragdoll Deaths ran in the middle of the game's own login to a server. It now waits until you are in the world, as on Fabric.
- **Bodies thrown back toward the archer** on Forge 1.21.5 to 1.21.11 and Fabric 26.1. There the game shows the killing arrow bouncing back before the body is made; the body now flies the way the arrow was going.
- **Bodies showed scrambled skins with Sodium.** With blood or lava burns on it, villagers, pillagers and many other mobs fell with the wrong parts of their skin all over the body. With Knees and Elbows on, arms and legs were drawn with the face and hair of the skin.

## 1.2.3

### New
- **Nothing extra to install on Quilt.** The Quilt jar now carries the parts of Fabric API it uses, as the Fabric jar does, so the Quilted Fabric API is no longer needed (it was never made for 1.21.1 or later anyway). A Fabric API you have is still used instead when it is newer.
- **Dismemberment** (Physics settings, off by default). At every death the head, arms and legs come off the body where they meet it and lie loose until the body goes. With Blood on, the cuts spray blood and drip for a few seconds, and each part that came off is bloody. Skeletons, snow golems, blazes and breezes come apart their own way, as before. Limbs come off in one piece: while Dismemberment is on, Knees and Elbows has no effect. On a server with Ragdoll Stuff, the corpses its server runs follow the server's Dismemberment setting, so every player sees the same parts come off. A limb that came off flops and comes to rest; it does not whip round or roll away.

- **Burning bodies.** A mob or player that dies burning keeps burning on the ground until water, rain or powder snow puts the flames out, with a hiss. A body that rolls into lava or onto fire catches fire, as a living mob does. Your own body keeps the flames you died in.

### Fixed
- **Parts that came off a body still moved together.** Holding or pushing one of a skeleton's bones, a blaze's rods, a breeze's pieces or a limb cut off by Dismemberment nudged all the others along with it. Each part now lies on its own.
- **Parts that came off a body still counted as one body.** With the torso carried away, the parts left behind could no longer be held or moved, and could stop being drawn. Each part is now a thing of its own: it can be held, pushed and carried wherever the others are, only the part you look at or hold is outlined, it sinks in lava alone, and when its time is up every part goes in its own puff of smoke (before, only the torso did). This goes for limbs cut off by Dismemberment, and always for skeletons, blazes, breezes and snow golems.
- **A blaze with Fresh Animations never came apart.** It fell as one lump two blocks wide. Its head and twelve rods now come apart as they do without the pack, and the arrows in that pack's skeleton quiver stay in the quiver instead of falling out.
- **Outlines of a body's parts floated in the sky.** While you looked at one part of a body that came apart, the parts lying behind you were outlined in the air in front of you (1.21.9 and later). Only what is in front of you is outlined now.
- **After a long fall, an arm or leg could sink into the ground** for a moment when the body landed, sometimes a few ticks long. Parts now stay out of the ground.
- **Knees and elbows bent past their stops when a body landed hard** (with Knees and Elbows on), for a moment up to 22 degrees, and much more when the game was busy. They now hold.
- **A body thrown by an explosion could lie there twitching.** A hard blow now and then folded a leg right up through the body, where it got stuck and kept jerking. Skeletons did it most. Such a leg now swings back out, and the body comes to rest.
- **Bodies were let go early when the physics was busy.** In a big crowd the oldest bodies vanished before their time. Now a busy game only makes the physics lighter. Max Active Ragdolls and Body Lifetime decide how many bodies lie at once.
- **A piston sometimes barely moved a body.** A body could be left inside the block where the piston's head ended up. It is now moved out in front of it.
- **Blood on one leg showed on all of them.** A cow's four legs, a spider's eight and other repeated parts share one patch of the mob's texture, so blood (and lava burns) on one appeared on every one. Each now has its own. The same goes for the bodies a Ragdoll Stuff server runs. Armor still burns the same on both legs.
- **Bodies with Fresh Animations and other Entity Model Features packs came apart wrongly** (GitHub issue 9). A creeper's torso lay a block away from its legs, a pig's, a cow's or a wolf's legs were drawn inside its body, and a creeper's or a pig's head stayed stuck to the body while its weight rolled about unseen. Such packs put their models together in their own animations, which stop while a mob is a body, so the bodies were drawn in the pack's raw pose. Now a body is built from the pack's pose and keeps it, each part is shaped like what the pack draws, and a head the pack draws inside the body moves as the head. A limb the pack draws where no part can be matched to it (Fresh Animations' spider legs) stays with the part it is drawn in. With such a pack, limbs stay straight: Knees and Elbows does not bend them.
- **Mobs with a resource pack's texture variant turned back into the plain mob when hurt or killed** (GitHub issue 11). With Entity Texture Features (or OptiFine) and a pack that gives mobs random textures, a zombie showing the pack's `zombie4` skin got the game's own zombie skin as soon as it bled, and kept it as a body. Blood and lava burns are now painted on the variant the mob shows.
- **Some bodies stayed red after death** (GitHub issue 10, 1.21 and 1.21.1). With Hide Death Tint on, a villager's body lay red in its clothes, and so did a sheep's wool, a horse's markings and other mods' layers drawn on a body. Only the mob's own model lost the tint; every layer does now.
- **A rare crash while new land was made** (26.1 and later). It is a bug in Minecraft itself ("moonPhase" is null), which the mod now guards against: the game read a value twice that it clears every tick, and new land getting its first mobs could catch it cleared.
- **Without Fabric API, blood had no drops or stains and the settings showed raw names** (Fabric, since 1.2.2). The jar lacked the part of Fabric API that loads a mod's own textures and translations; it carries it now. Each part it carries is also now the one made for your game version: one made for the newest version a jar covers could break on the older ones, and even replaced the Fabric API you had there.

## 1.2.2

The release of 1.2.2-beta, with these on top:

### Changed
- **With Ragdoll Stuff, the bodies of the dead follow Ragdoll Deaths' settings.** The bodies Ragdoll Stuff's server runs for every player now follow only Ragdoll Deaths' settings, never Ragdoll Stuff's (whose settings are for its living ragdolls): Always Vanilla Death, Player Ragdolls, Thrown Riders, Hit Strength, Explosion Strength, Body Lifetime, Max Active Ragdolls, Player Body Until Respawn, Water Behavior, Sink in Lava, Push Bodies, Reflexes, Leg Kicks, Knees and Elbows and Body Interactions. Skeletons come apart, a snow golem loses its head and blazes and breezes drop their rods, as on bodies Ragdoll Deaths runs itself. On a dedicated server they are read from the server's own `config/ragdolldeaths.json`, written with the defaults the first time it starts with both mods.

### Fixed
- With Ragdoll Stuff and Knees and Elbows on, its bodies were drawn with a gap at the waist: each upper leg was put where the server's whole leg was. Bodies drawn from the server now have knees exactly when the server's do.
- With Ragdoll Stuff, skeletons never came apart.
- A piston that fired while the game froze for a moment could leave a body unpushed, when a part of it lay just beside the piston's head.
- With Knees and Elbows on, a body that landed hard could come to rest with a knee or an elbow folded far past its stop (once 82 degrees), more often while the game was busy. A knee or an elbow far past its stop is now turned back to it.
- A mob that died while the game froze for a second or more (a lag spike) vanished in a puff of smoke instead of leaving a body: the game heard of its death and its removal at once and never drew it dead. It now gets its body where it stood.
- A body pressed against a wall could catch on the seam between two of its blocks. A zombie that died in a bubble column one block wide could stay stuck under the water instead of rising. A wall's blocks now count as one smooth face.

## 1.2.2-beta

### New
- **Lying bodies react to the world.** An explosion or a wind charge near a body that already lies there throws it, the way it knocks back living things; a piston pushes it along with the block it moves; and currents carry bodies twice as fast as before. A magma bubble column now pulls a body down as it should (it held it up a little), and a soul sand one carries it up faster, so a body standing in a one-block shaft no longer stays stuck against the walls.
- **Limbs no longer pass through each other.** Parts that the model draws inside each other (legs meeting at the hips) used to pass through each other for good; now they collide too, never going further inside each other than the model draws them, so a leg never sinks into or goes through the other leg or an arm.
- **Elytras have a shape of their own.** The wings on a body's back are a part of the body: they stop at the ground and at walls, and the body's own arms and legs stop at them.
- **Body interactions: hold and push bodies.** Look at a body within your reach for mobs (as far as your entity interaction range goes, so a longer reach from an attribute, a weapon or another mod reaches further too): a thin white outline shows around it. Hold the left mouse button to hold it (it hangs in front of you and swings round with you as you walk and turn; let go to drop it). While you hold it, the scroll wheel brings it closer or sends it further, from one block up to your reach, instead of changing your hotbar slot, and it stays outlined wherever you look, in first or third person. Press the right mouse button to shove a body, held or not (a held body is let go); your arm swings, and other players see the swing. Only you see the body move. New setting **Body Interactions** (Physics, on by default).
- **Body Interactions Guide.** While you look at a body or hold one, the controls show next to the crosshair as small key caps: LMB Hold, RMB Push, and while holding, SCRL ↑ Closer and SCRL ↓ Further. New setting **Body Interactions Guide** (Physics, on by default) hides them.

### Changed
- **The ragdolls now live in a library, Frostfleee Library Modules,** which comes inside the Ragdoll Deaths jar: you still install one file, and there is no separate library to download. Mod Menu lists it under Ragdoll Deaths. Ragdoll Deaths turns the library's death bodies on and keeps its settings screen and its settings file (`config/ragdolldeaths.json`, unchanged). The same library runs the new mod Ragdoll Stuff, so both share one physics engine.
- **No Fabric API to install on Fabric.** The Fabric jar now carries the parts of Fabric API it uses (Mod Menu lists them under the mod). If you have Fabric API anyway, the newer copy of each part is used. Quilt still needs the Quilted Fabric API.
- **Ragdoll Deaths can now be installed on a server too.** It does nothing there, except turn on Ragdoll Stuff's death bodies: Ragdoll Stuff makes dead mobs and players into bodies only with Ragdoll Deaths installed alongside it on the server (in single player, in your game).
- **With Ragdoll Stuff on the server,** a body the server runs is drawn where the server says, the same for every player, instead of this client simulating its own: there is never a second body for one death.

### Fixed
- **Minecraft 26.2 crashed when a body was drawn** (since 1.2.0; 26.3 was fine). The 26.2-26.3 jar is built on 26.3 and used a JOML call that 26.2's older JOML does not have. Every release jar is now checked against the oldest game version it is for.
- **Players' and mannequins' bodies weighed almost nothing.** Their weight was taken from the tiny box the game gives a dying player (a fifth of a block), so it came out about a hundredth of a zombie's, and a gentle bump could throw it far. It is now taken from their size standing, like every other mob's.
- **A light body under a heavy one could be flung about.** A dead wolf's leg caught under a dead horse could be torn far from its body, and the body thrashed for a moment or was shot through the floor (rare). A joint pulled that far apart is now put back together at once.
- **A limb could keep circling at the end of its reach.** A limb that came to rest against the end of a joint's range that is wider one way than the other (a four-legged mob's legs, a head) could slide round that end for ever instead of lying still, and its body never came to rest. It now stops there.
- **A body could be flung when someone teleported next to it.** A player or mob that teleported (a command, an ender pearl, a chorus fruit) counted as walking the whole way in one tick, and a body on that line or where it landed was thrown at tens of blocks a second. Only real walking pushes a body now.
- **A body could jump back to where its mob died.** When the server was slow to remove a dead mob (a busy server, a lot of deaths at once), its body was let go after two seconds and the still-dying mob was given a new body where it died, which fell over again. A body now lasts until its mob is removed.
- **A creeper that died against a wall or on a ledge could keep moving for ever** (GitHub issue 4). A body that stayed standing or leaned on a wall, its head resting at the end of its turn, kept whirling its head round and slowly walked the whole body along. A head (or any part) resting at the end of a joint's reach that is wider one way than the other is now held there, and the body lies still within a few seconds.
- **A mob could die with no body when the game was busy.** A body was made only once your game had started the mob's death animation, and a game slow to start it (seen on 1.21.1) let some mobs die the vanilla way. A body is now made the first time the mob is drawn after it died.
- **With shaders, bodies started in the wrong place and flew off** (Iris and Oculus, with most shader packs). A shader pack draws every mob a second time, seen from the sun, for its shadows; a body built from that drawing started metres away, often behind you and up in the air, and was flung. Bodies are now built only from the normal drawing, and their shadows fall where they lie.

## 1.2.1

### New
- **Mobs in boats and minecarts get a body.** A mob that dies seated in a boat, a raft or a minecart (of any kind) slumps out of the seat with the vehicle's momentum and falls, instead of the vanilla death. This does not depend on Thrown Riders.
- **25 languages.** The settings screen is now also in European Portuguese, Latin American Spanish (Mexico, Argentina, Chile, Uruguay and Venezuela), Traditional Chinese (Taiwan and Hong Kong), Japanese, Korean, Polish, Turkish, Ukrainian, Italian, Indonesian, Vietnamese, Czech and Dutch. They were written without a native speaker's check.

### Changed
- **Blood is out of beta** (still off by default), and much more of it:
  - New particles: round drops in a few shades of red that fall and leave a small stain where they land, a puff of fine red mist where the blow struck, drips from the wound and a splatter on a hard landing.
  - Stains on the ground: a pool spreads under the wound once the body lies still, and a hard landing leaves a stain where it hit. Stains lie flat on the block and fade away after about half a minute, and never form on water or lava.
  - Blood on the mobs themselves: a dead body has blood on its skin around the wound and here and there, and living mobs that are hurt show blood too, more the more health they have lost. A mob keeps its blood when it dies.
- **Skeletons always come apart.** A hard blow breaks them at once; after a gentle death the body falls whole and breaks where it lands; one that never lands (in the void, in deep water) lets its bones go after 1.5 seconds, with no throw. The **Skeletons Break Apart** setting is removed.
- **A new settings screen.** Two settings to a row, in General, Physics, Motion and Environment, then Always Vanilla Death and the Reset to Defaults and Done buttons. The Beta section is gone: Blood is in General, Fall Reflexes and Explosion Throw are in Motion (they still need Physics Bodies on).
- **One limit for bodies.** Max Physics Bodies is removed: physics bodies now follow **Max Bodies** (64 by default).
- **Death Camera Circling** is now called **Death Camera Rotation**.
- **Dying Muscles is removed**, the setting and the feature: a body is limp from the moment it dies, apart from Fall Reflexes and Leg Kicks.
- Settings files from 1.2.0 and older still load; `maxBodies`, `muscleSeconds` and `skeletonsBreak` in them are ignored.

### Fixed
- **An elytra stayed behind.** On a body, an elytra (on a player or a mob) stayed where the wearer stood, upright, instead of turning and falling with the body. It now stays on the body's back.
- **The block inside a sulfur cube stayed behind** (26.2 and 26.3). It now turns and falls with the cube's body.
- **A thin limb could sink into the edge of a block.** When a body slid off a ledge, a limb as thin as an enderman's arm, dragged over the edge, could end up inside the block. It now slides over the edge.

## 1.2.0

### New
- **Stuck Arrows on Bodies** (setting, on by default). Arrows that hit a mob stay in its dead body, the way they show on players, follow the part they are in as the body falls, and go when the body disappears.
- **Stuck Arrows on Living Mobs** (setting, off by default). With the first setting on, living mobs show the arrows stuck in them too. It is only drawn on your screen, like everything else in the mod.

### Changed
- **Knees and Elbows are out of beta** (still off by default, now in the Physics section). They bend only the way a person's do: the knee hinges at the front of the leg and the elbow at the back of the arm, up to 89 degrees one way and not at all the other. The two halves of a limb stay joined along that edge, so you can no longer see into a limb through the cut. A player's sleeves and trouser legs bend with the limb, and the arrows and bee stingers stuck in a player follow it too.

### Fixed
- **The Forge jar for 1.21 and 1.21.1 did not load on Minecraft 1.21.** Forge for 1.21 could not start the mod, and the game opened with a loading error. It now loads on both.
- **Limbs could shake or blur while a body landed.** Arms and legs could flick back and forth very fast for the first second after death. They now ease after the physics and stay attached at their joints. This also fixes knees and elbows flickering where the two halves overlap.
- **A body could vanish early.** If the game removed a dead mob or player just before the mod was told, a body that should have stayed was dropped.
- **A mob's second skin did not burn in lava.** A horse's white markings, a villager's clothes, the outer layer of a drowned or a stray, a sheep's wool, a slime's outer jelly, collars and a tropical fish's pattern stayed untouched on a burnt body. They now burn exactly where lava touched them, like the skin under them.
- **Hats, sleeves, jackets and trouser legs stayed with the torso on bodies** (1.21 and 1.21.1 only). They now follow the head or limb they cover.
- Bodies in lava now take turns working out which pixels burn, so several of them at once cost less time.

## 1.1.3

### New
- **Riders are physics bodies.** A rider that dies on a living mount (a skeleton horseman, a spider or chicken jockey, a pillager on a ravager, a player on a horse) leaves its seat with the mount's momentum, pushed away from the blow, and tumbles to the ground, instead of playing the 1.0 animation.
- **Mannequins** get a body like a player's instead of the vanilla death.
- **Armor and held items burn in lava.** Armor, horse and wolf armor and llama carpets burn black exactly where they were under the lava, like the skin under them. A held item burns black once the hand holding it goes in. Netherite and anything else that does not burn in lava keeps its look.
- **Push Dead Bodies** (setting, on by default). A player or living mob that walks into a physics body pushes it along. Only you see it move, and the body never pushes back, so moving stays exactly as in vanilla.
- **Blood (Beta)** (setting, off by default). A spray of blood from where the killing blow struck, a few drops while the body is fresh, and a splatter on a hard landing. Bones, golems, slimes, blazes, breezes, shulkers, allays, vexes and mannequins never bleed, and nothing bleeds in lava.

### Fixed
- **Bodies above the build limit did not fall.** A mob or player that died at y 320 or higher froze where it died, shook for a second and vanished, instead of falling: the game counts those heights as never loaded, and the body was let go on its first tick. Now only whether the chunk under the body is loaded counts.
- On NeoForge 26.2 and 26.3 a warning came up at startup about the mod's icon (NeoForge renamed the setting for it).

### Changed
- **One Body Lifetime.** Body Lifetime and Physics Body Lifetime are now one setting, Body Lifetime (5 seconds by default, 1 to 60), in the General section. It sets how long a body stays with Physics Bodies on or off; with Physics Bodies off, the death animations play out as before and the body then lies there for the rest of its lifetime. The old `lifetimeTicks` in the settings file is no longer read.
- **A Beta section** in the settings, after Physics, holds Knees and Elbows and Blood.
- **Death Camera is on by default.**
- A player whose skin cannot be burnt pixel by pixel is still drawn burnt black, but their armor and held items now burn (or not) on their own instead of all going dark.

## 1.1.2

### New
- **Death Camera Distance and Death Camera Circling** (settings). How far the death camera stays from your body, from 1.5 to 10 blocks, and whether it slowly circles it or holds the angle it started from.
- **Translations.** The settings screen is now also in Brazilian Portuguese, Spanish, German, French, Russian and Simplified Chinese.

### Fixed
- **Living mobs looked broken after one of their kind died** (1.21 and 1.21.1 only). Once a sheep, chicken or other mob was killed, the living ones of the same kind were drawn bent and twisted, with their bodies tipped over. On these versions every mob of a kind is drawn with one shared model, and the dead one's pose stayed on it; the model is now put back as it was each time a body has been drawn. ([#3](https://github.com/Frostfleee/Ragdoll-Deaths/issues/3))
- **Resource packs made for Entity Model Features** (Fresh Animations, AL's packs and other "3D mobs" packs) no longer break the bodies. Bodies stood frozen in a T-pose or had their joints in the wrong places: EMF kept animating the pack's model over the body's pose, and the pack's models put the limbs' shapes in their own parts. Now EMF's animations pause on a mob while it is a ragdoll, and each limb is shaped from the vanilla part EMF keeps behind the pack's model, while the pack's model is what is drawn.
- **A body far from where its mob died turned invisible.** Once a body had been thrown or carried about 70 to 80 blocks from its death spot (a little more or less by the mob's size), it vanished, though its dust, splashes and sounds went on. Whether to draw it was decided by where the mob died, both by the game's render distance and by Max Render Distance; it is now decided by where the body lies.

## 1.1.1

### New
- **Minecraft 1.21 to 1.21.11.** Every loader now also runs on 1.21 to 1.21.11, with the same physics bodies (Forge from 1.21.3 for the 1.21.2-1.21.4 group, as there is no Forge for 1.21.2). Pick the jar for your version group: 1.21-1.21.1, 1.21.2-1.21.4, 1.21.5-1.21.8, 1.21.9-1.21.10 or 1.21.11. Forge splits two of them further, as its own event bus changed in 1.21.6: 1.21.3-1.21.4, 1.21.5 and 1.21.6-1.21.8.
- **Death camera follows your body.** While you are dead, the view follows your own body's head and slowly circles it, keeping out of walls, instead of staying third person where you died.
- **Player Body Until Respawn** (setting, on by default). A player's body stays where it fell until that player respawns, instead of going after the body lifetime.

  ![The death camera following your body, which stays until you respawn](https://cdn.modrinth.com/data/1eTrUOwY/images/7223d04675607fa8f82eefbea9fdbf4110129b65.gif)

- **Shulkers are physics bodies.** The killing blow knocks the shell over and it tumbles as the full box it is; when its time is up it breaks like a shulker box of its color, with the box's breaking sound.
- **New icon.** A zombie lying on open grass, with soft shadows.

### Fixed
- Your own body was thrown about three times too far by the killing blow: the knockback was counted twice.
- Your own body could vanish a moment after you died, while you were still on the death screen: a dead player is removed differently from a dying mob, and their body was not kept.
- The Quilt jars did not load on Quilt: they did not say they use Fabric's mappings, and Quilt read their Minecraft version range as a single bound.
- On Forge, a loading-error screen came up at startup and the mod's own resources (its settings text and icon) were left out: the jar had no pack.mcmeta.

## 1.1.0

Dead mobs are now real physics bodies instead of playing a fixed animation.

### New
- **Physics bodies.** A dying mob becomes a set of rigid parts joined at its joints. It falls, tumbles, slides and comes to rest on whatever blocks are there: stairs, slabs, fences, walls. It is built from the mob's own model, so armor and held items follow. Every mob gets one except the shulker (which followed in 1.1.1) (and the Ender Dragon, Wither and armor stands, which stay vanilla).
- **The killing blow matters.** A melee hit pushes the part it struck and knocks the body back; Knockback, sprint hits and Punch bows throw it further. Arrows hit the part they pass through. Explosions (creepers and TNT) fling every body away from the blast and are blocked by walls. A mace smash drives the body down.
- **Dying muscles.** For about a second and a half the body braces, reaches and curls, then goes limp. Arms go out in a forward fall; limbs twitch a little after landing.
- **Water and lava.** Bodies float instead of sinking, drift with the current, rise fast in a soul sand bubble column and slowly in a magma one. In lava they float higher, and the pixels that touched the lava are burnt black for good, with a darker ring around them.
- **Materials.** Bodies slide far on ice, bounce on slime, hang in cobwebs and sink part way into powder snow.
- **Special mobs.** Skeletons break apart at the joints when hit or landing hard. A snow golem's pumpkin (or its head, when sheared) rolls off. Blaze and breeze rods drop free. Spiders flip onto their backs and curl their legs; four-legged animals roll onto their side.
- **Sounds and dust.** Bodies thud on the block they land on, splash in water and clatter when they are loose bones. Only you hear them.
- **Settings.** A Physics section: Physics Bodies (off brings back the 1.0 animations), Knees and Elbows (beta, off by default), Physics Body Lifetime (5 seconds by default), Physics Quality, Max Physics Bodies, Explosion Throw, Dying Muscles, Fall Reflexes, Skeletons Break Apart, Impact Sounds, Impact Dust, Death Camera.

### Fixed
- On 26.1.x a render hook did not apply, so limb and armor posing could fail there.

### Known limits
- With dozens of bodies in the air at once the physics costs a few milliseconds per tick. It lightens itself and, if still far over, lets the oldest bodies go early.
- Lava burn marks do not show on armor or clothing layers, and a player's skin darkens as a whole.
- The death camera switches to third person where you died; it does not follow the body.
- A rider that dies on its mount still uses the 1.0 animation.
