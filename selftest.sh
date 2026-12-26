#!/usr/bin/env bash
# Runs the in-world self-test (see src/main/java/.../client/SelfTest.java) for one loader and game version and prints
# its SELFTEST lines. The game creates a world, kills a few mobs and the player, and quits by itself.
#
# Usage: ./selftest.sh fabric|quilt|neoforge|forge <gradle -P properties...>
#   e.g. ./selftest.sh fabric -Pminecraft_version=1.21.10 -Pcompat=mc1_21_9 ...    (1.21.x Fabric/Quilt use legacy/)
# EMF=1 runs it with Entity Model Features, Entity Texture Features and resource packs made for them (Fresh Animations,
# AL's packs) installed in the test game, then takes them out again (see selftest-emf.py).
# LAYERS=1 does the same with 3D Skin Layers and skins that have a full second layer (see selftest-layers.py), and
# SODIUM=1 with Sodium (Fabric, Quilt and NeoForge); both together install both.
set -uo pipefail
cd "$(dirname "$0")"
# Python as a plain program. The Microsoft Store's "python" (Python Install Manager) runs it inside an app package,
# which sees a copy of AppData\Local of its own: the build folders there (library and release jars) look empty to it.
python() {
	local exe
	for exe in "$(cygpath -u "${LOCALAPPDATA:-}")"/Python/bin/python.exe "$(cygpath -u "${LOCALAPPDATA:-}")"/Python/pythoncore-*/python.exe \
		"/c/Program Files"/Python3*/python.exe; do
		if [ -x "$exe" ]; then
			"$exe" "$@"
			return
		fi
	done
	command python "$@"
}
loader=$1; shift
case $loader in
	fabric) dir=legacy; extra=("-Ploader=fabric") ;;
	quilt) dir=legacy; extra=("-Ploader=quilt" -PquiltRun) ;;
	fabric26) dir=.; extra=("-Ploader=fabric") ;;
	quilt26) dir=.; extra=("-Ploader=quilt" -PquiltRun) ;;
	neoforge) dir=neoforge; extra=() ;;
	# Forge's development run reads the mod's resources from the build folder by its real path, which a sandbox that
	# redirects AppData can hide; the self-test builds Forge in the home folder instead.
	forge) dir=forge; extra=("-Pbuild_root=$HOME/.ragdolldeaths-selftest") ;;
esac
log=$(mktemp)
# The game stays off the screen and away from the mouse for the whole run (see test-window-guard.ps1).
guard_stop=$(mktemp -u)
# VulkanMod runs (and SECOND_MONITOR=1, their baseline) are put on the second monitor instead (see test-window-guard.ps1).
guard_flag=""
[ -n "${VULKAN:-}${SECOND_MONITOR:-}" ] && guard_flag=-SecondMonitor
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$(cygpath -w "$PWD/test-window-guard.ps1")" "$(cygpath -w "$guard_stop")" $guard_flag > /dev/null 2>&1 &
trap 'touch "$guard_stop"' EXIT
# A 1.21.x Quilt run loads the library from its mods folder: the real jar, with the Fabric API modules inside it, as a
# player has it (Loom leaves out the jars nested in a library it maps for a development run, see legacy/build.gradle).
rm -f legacy/run/mods/frostfleee-library-modules-selftest.jar
if [ "$loader" = quilt ]; then
	library_in_mods=""
	for arg in "$@"; do
		case $arg in -Plibrary_jar=*) library_in_mods=${arg#-Plibrary_jar=} ;; esac
	done
	[ -f "$library_in_mods" ] || { echo "SELFTEST RESULT FAIL: missing the library jar $library_in_mods"; exit 1; }
	mkdir -p legacy/run/mods
	cp "$library_in_mods" legacy/run/mods/frostfleee-library-modules-selftest.jar
	trap 'touch "$guard_stop"; rm -f legacy/run/mods/frostfleee-library-modules-selftest.jar' EXIT
fi
# VULKAN=1 runs it with VulkanMod (Fabric only) in the test game, then takes it out again (GitHub issue 7: bodies
# flickered with it). It composes with EMF=1, as the report had Fresh Animations too. A VulkanMod jar is never left in
# the mods folder: every run takes out any first.
case $loader in fabric26 | quilt26) vulkan_run=run ;; *) vulkan_run=legacy/run ;; esac
rm -f run/mods/VulkanMod*.jar legacy/run/mods/VulkanMod*.jar
if [ -n "${VULKAN:-}" ]; then
	case $loader in fabric | fabric26) ;; *) echo "SELFTEST RESULT FAIL: VulkanMod is made for Fabric only"; exit 1 ;; esac
	vulkan_game=""
	for arg in "$@"; do
		case $arg in -Pminecraft_version=*) vulkan_game=${arg#-Pminecraft_version=} ;; esac
	done
	vulkan_cache="$HOME/.ragdolldeaths-selftest/vulkan-cache"
	vulkan_jar=$(python selftest-vulkan.py "$vulkan_game" "$(cygpath -w "$vulkan_cache")" | tr -d '\r') || { echo "SELFTEST RESULT FAIL: no VulkanMod for $vulkan_game"; exit 1; }
	mkdir -p "$vulkan_run/mods"
	cp "$vulkan_cache/$vulkan_jar" "$vulkan_run/mods/"
	# Windowed, for the guard to put it on the second monitor: VulkanMod may not draw a hidden window;
	# every other run stays fullscreen and hidden.
	touch "$vulkan_run/options.txt"
	cp "$vulkan_run/options.txt" "$vulkan_run/options.txt.before-vulkan"
	sed -i 's/^fullscreen:true/fullscreen:false/' "$vulkan_run/options.txt"
	echo "VULKAN mode: $vulkan_jar, windowed on the second monitor"
fi
# SECOND_MONITOR=1: the same window placement without VulkanMod, for the flicker check's baseline (selftest-flicker.py).
if [ -n "${SECOND_MONITOR:-}" ] && [ -z "${VULKAN:-}" ]; then
	touch "$vulkan_run/options.txt"
	cp "$vulkan_run/options.txt" "$vulkan_run/options.txt.before-vulkan"
	sed -i 's/^fullscreen:true/fullscreen:false/' "$vulkan_run/options.txt"
fi
# On the second monitor, the desktop is captured in bursts while the camera holds still (test-screen-capture.ps1), and
# FRAMES=<folder> keeps them for selftest-flicker.py.
if [ -n "${VULKAN:-}${SECOND_MONITOR:-}" ]; then
	extra+=(-Pflickerwatch)
	frames=${FRAMES:-$(mktemp -d)}
	capture_stop=$(mktemp -u)
	powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$(cygpath -w "$PWD/test-screen-capture.ps1")" "$(cygpath -w "$log")" "$(cygpath -w "$frames")" "$(cygpath -w "$capture_stop")" > /dev/null 2>&1 &
fi
args=("$@")
# Runs the game once, its output into the file given. OneDrive sometimes locks files under build/ or turns them into
# its own placeholders ("Cannot snapshot ... not a regular file", the VulkanMod run of 2026-12-11), and the network
# can drop: both are tried again, with or without EMF (the EMF runs once had no retry).
run_game() {
	# OneDrive sometimes locks files under build/; try again when that is what stopped the build.
	for attempt in 1 2 3 4; do
		timeout 1500 ./gradlew -p "$dir" runClient -Pselftest "${extra[@]}" "${args[@]}" > "$1" 2>&1
		rc=$?
		if grep -aqE "stale outputs|Unable to delete|being used by another process|Cannot snapshot|unreadable" "$1"; then
			rm -rf "$dir/build/classes" "$dir/build/resources" 2> /dev/null
			sleep 5
			continue
		fi
		# This computer's network can drop for a moment (2026-12-03 10:10: no DNS, and NeoForge's build could not fetch
		# Minecraft's version manifest, which it reads on every run). When that stopped the build before the game started
		# (no line from the game's own threads), wait and try again; a game that started is never run twice.
		if ! grep -aq "\[main/" "$1" && grep -aqE "UnresolvedAddressException|UnknownHostException|java\.net\.ConnectException|Could not resolve host" "$1"; then
			echo "network down while setting up the game (attempt $attempt): trying again in 30 s"
			sleep 30
			continue
		fi
		break
	done
}
# Their jars are never left in the mods folder: every run takes out any first.
rm -f {.,legacy}/run/mods/{skinlayers3d,sodium}-*.jar
if [ -n "${EMF:-}${LAYERS:-}${SODIUM:-}" ]; then
	case $loader in
		fabric26|quilt26) run=run; emfloader=fabric ;;
		fabric|quilt) run=legacy/run; emfloader=fabric ;;
		neoforge) run="$(cygpath -u "$LOCALAPPDATA")/ragdolldeaths-build/neoforge/run"; emfloader=neoforge ;;
		forge) run="$HOME/.ragdolldeaths-selftest/forge/run"; emfloader=forge ;;
	esac
	game=""
	for arg in "$@"; do
		case $arg in
			-Pminecraft_version=*) game=${arg#-Pminecraft_version=} ;;
			-Pforge_version=*) [ -z "$game" ] && game=${arg#-Pforge_version=} && game=${game%%-*} ;;
		esac
	done
	mode=EMF prepare=selftest-emf.py cache="$HOME/.ragdolldeaths-selftest/emf-cache"
	extra_mods=()
	if [ -n "${LAYERS:-}${SODIUM:-}" ]; then
		mode="${LAYERS:+LAYERS}${SODIUM:+SODIUM}" prepare=selftest-layers.py cache="$HOME/.ragdolldeaths-selftest/layers-cache"
		extra_mods=(${LAYERS:+3dskinlayers} ${SODIUM:+sodium})
	fi
	# Exactly the files it chose: the cache keeps older versions too, and two copies of EMF in mods/ is two mods.
	emf_files=$(python "$prepare" "$emfloader" "$game" "$(cygpath -w "$cache")" "${extra_mods[@]}" | tr -d '\r') || { echo "$mode mode: nothing to install for $emfloader $game"; exit 1; }
	mkdir -p "$run/mods" "$run/resourcepacks"
	rm -f "$run"/mods/entity_model_features-*.jar "$run"/mods/entity_texture_features-*.jar "$run"/mods/skinlayers3d-*.jar "$run"/mods/sodium-*.jar
	while read -r kind file; do
		case $kind in
			mod) cp "$cache/mods/$file" "$run/mods/" ;;
			pack) cp "$cache/packs/$file" "$run/resourcepacks/" ;;
		esac
	done <<<"$emf_files"
	touch "$run/options.txt"
	cp "$run/options.txt" "$run/options.txt.before-emf"
	# every pack, listed both as chosen and as allowed although made for another game version
	packs=$(sed -n 's/^pack //p' <<<"$emf_files" | python -c "import json,sys; print(json.dumps(['file/'+l.strip() for l in sys.stdin if l.strip()]))")
	grep -v '^resourcePacks:\|^incompatibleResourcePacks:' "$run/options.txt.before-emf" > "$run/options.txt"
	echo "resourcePacks:[\"vanilla\",${packs#[}" >> "$run/options.txt"
	# A pack made for this version and listed as incompatible is skipped at the first start (the layered skins always are).
	[ $mode != EMF ] && packs="[]"
	echo "incompatibleResourcePacks:$packs" >> "$run/options.txt"
	# The game only applies newly listed packs from its next start: the first run just registers them.
	[ $mode = EMF ] && run_game "$log"
	run_game "$log"
	echo "$mode mode: $(grep -a 'Reloading ResourceManager' "$log" | head -1 | tr ',' ' ' | grep -o 'file/' | wc -l) resource packs applied"
	rm -f "$run"/mods/entity_model_features-*.jar "$run"/mods/entity_texture_features-*.jar "$run"/mods/skinlayers3d-*.jar "$run"/mods/sodium-*.jar
	sed -n 's/^pack //p' <<<"$emf_files" | while read -r pack; do rm -f "$run/resourcepacks/$pack"; done
	mv "$run/options.txt.before-emf" "$run/options.txt"
else
	run_game "$log"
fi
# Gradle can still be writing the game's last lines into the log when it hands control back (once, 2026-11-28, the
# RESULT line arrived after it had been looked for): wait for Gradle's own closing line, written last, before reading.
for wait in $(seq 1 60); do
	grep -aqE "^BUILD (SUCCESSFUL|FAILED)" "$log" && break
	sleep 1
done
grep -a "SELFTEST title\|SELFTEST in world\|SELFTEST [0-9]\|Loading Minecraft .* with \(Fabric\|Quilt\)\|Mixing .* from frostfleeelib\|Exception\|Disabling ragdolls\|Physics ragdoll failed" "$log" | grep -v "^\s*at " | sed 's/^.*\(SELFTEST\)/\1/' | cut -c1-220 | head -40
result=$(grep -a "SELFTEST RESULT" "$log" | sed 's/^.*\(SELFTEST\)/\1/')
# On the second monitor, the screen taken during the flicker watch must hold steady: a body drawn on some frames and
# not others (GitHub issue 7, VulkanMod) fails the run. Measured 2026-12-11: at most 0.002% with VulkanMod (fire's own
# flicker), so 0.5% is far from noise and far below one body (about 2% of the screen).
if [ -n "${capture_stop:-}" ]; then
	touch "$capture_stop"
	sleep 2
	echo "screen frames: $frames"
	flicker=$(python selftest-flicker.py "$(cygpath -w "$frames")" 0.5)
	flicker_rc=$?
	echo "$flicker" | tail -6
	verdict=$(echo "$flicker" | tail -1 | tr -d '\r')
	if [ $flicker_rc = 0 ]; then
		result=${result:+$result, screen steady ($verdict)}
	else
		result=${result:+$(echo "$result" | sed 's/RESULT PASS/RESULT FAIL/'), screen NOT steady ($verdict)}
	fi
fi
# Last and uncut: selftest-all.sh reads this line, however much came before it.
echo "$result"
echo "mixins applied: $(grep -ac 'from frostfleeelib\|from #frostfleeelib' "$log")  gradle rc=$rc  log=$log"
# VulkanMod comes out again, and the options as they were (see VULKAN above).
rm -f "$vulkan_run"/mods/VulkanMod*.jar
[ -f "$vulkan_run/options.txt.before-vulkan" ] && mv "$vulkan_run/options.txt.before-vulkan" "$vulkan_run/options.txt"
