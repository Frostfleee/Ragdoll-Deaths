package com.frostfleee.ragdolldeaths.client.config;

import com.frostfleee.lib.client.Compat;
import com.frostfleee.lib.client.ConfigStore;
import com.frostfleee.lib.client.OreSettings;
import com.frostfleee.lib.client.RagdollSettings;
import com.frostfleee.lib.client.SettingKeys;
import com.frostfleee.lib.client.SettingsTabs;
import com.frostfleee.lib.core.Clamp;
import com.frostfleee.lib.core.RagdollConfig;
import com.frostfleee.lib.core.WaterBehavior;
import com.mojang.serialization.Codec;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;
import java.util.function.Function;
import java.util.function.IntConsumer;
import java.util.function.IntFunction;
import net.minecraft.client.OptionInstance;
import net.minecraft.client.Options;
import net.minecraft.client.gui.components.EditBox;
import net.minecraft.client.gui.components.Tooltip;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;

/** Ragdoll Deaths' part of the settings screen (see RagdollSettings). */
public final class DeathsSettings implements RagdollSettings.Part {
	private static final String KEY = "ragdolldeaths.config.";
	private static final int LIST_WIDTH = 310;

	private final RagdollConfig draft;

	private DeathsSettings(RagdollConfig draft) {
		this.draft = draft;
	}

	/** Every switch but the first, whose key is the library's own (see ToggleKey). */
	private static final String[] SWITCHES = {"playerRagdolls", "hideDeathTint", "physicsRagdolls", "kneesAndElbows", "limbAnimation", "reflexes", "legKicks",
			"pushBodies", "bodyInteractions", "bodyInteractionsGuide", "bodyInteractionsOutline", "fightThroughBodies", "blood", "dismemberment",
			"stuckArrows", "stuckArrowsOnLiving", "arrowSync", "arrowsNailBodies", "impactSounds", "impactParticles", "deathCamera", "deathCameraCircles",
			"playerBodyUntilRespawn", "lavaSink", "fallImpact", "throwRiders"};

	/** Adds the settings to the screen and a key for each switch to the game's Controls; gives what opens the screen. */
	public static Function<Screen, Screen> register() {
		RagdollSettings.add(0, () -> new DeathsSettings(ConfigStore.get().copy()), () -> new DeathsSettings(RagdollConfig.defaults()));
		SettingKeys.add(KEY, SWITCHES);
		return RagdollSettings::new;
	}

	@Override
	public void addTabs(SettingsTabs tabs) {
		RagdollConfig c = draft;

		// Nailing needs Arrow Sync: turning that off turns nailing off, and turning nailing on turns Arrow Sync on.
		List<OptionInstance<Boolean>> arrows = new ArrayList<>();
		OptionInstance<Boolean> arrowSync = toggle("arrowSync", c.arrowSync, v -> {
			c.arrowSync = v;
			if (!v) {
				arrows.get(1).set(false);
			}
		});
		OptionInstance<Boolean> arrowsNailBodies = toggle("arrowsNailBodies", c.arrowsNailBodies, v -> {
			c.arrowsNailBodies = v;
			if (v) {
				arrows.get(0).set(true);
			}
		});
		arrows.add(arrowSync);
		arrows.add(arrowsNailBodies);

		tabs.tab(0, section("general"), "general", SettingsTabs.BASICS,
				toggle("enabled", c.enabled, v -> c.enabled = v),
				toggle("playerRagdolls", c.playerRagdolls, v -> c.playerRagdolls = v),
				toggle("hideDeathTint", c.hideDeathTint, v -> c.hideDeathTint = v));

		tabs.tab(10, section("performance"), "performance", SettingsTabs.BASICS,
				quality(c),
				slider("maxActiveRagdolls", 4, 256, c.maxActiveRagdolls, v -> count("bodies", v), v -> c.maxActiveRagdolls = v),
				slider("maxRenderDistance", 8, 256, (int) c.maxRenderDistance, v -> Component.translatable(KEY + "blocks", v), v -> c.maxRenderDistance = v),
				slider("bodyLifetimeTicks", 1, RagdollConfig.MAX_BODY_LIFETIME_TICKS / 20, c.bodyLifetimeTicks / 20,
						v -> count("seconds", v), v -> c.bodyLifetimeTicks = v * 20));

		tabs.tab(SettingsTabs.MOBS, section("excludedEntities"), "mobs", SettingsTabs.BASICS,
				idList("excludedEntities", c.excludedEntities, ids -> c.excludedEntities = ids));

		tabs.tab(100, section("physics"), "physics", SettingsTabs.BODIES,
				toggle("physicsRagdolls", c.physicsRagdolls, v -> c.physicsRagdolls = v),
				toggle("kneesAndElbows", c.kneesAndElbows, v -> c.kneesAndElbows = v),
				percent("hitReactionStrength", 0, 200, c.hitReactionStrength, v -> c.hitReactionStrength = v),
				percent("explosionStrength", 0, 200, c.explosionStrength, v -> c.explosionStrength = v),
				percent("bounceStrength", 0, 200, c.bounceStrength, v -> c.bounceStrength = v));

		tabs.tab(110, section("animation"), "animation", SettingsTabs.BODIES,
				percent("animationSpeed", 50, 200, c.animationSpeed, v -> c.animationSpeed = v),
				toggle("limbAnimation", c.limbAnimation, v -> c.limbAnimation = v),
				toggle("reflexes", c.reflexes, v -> c.reflexes = v),
				toggle("legKicks", c.legKicks, v -> c.legKicks = v));

		tabs.tab(SettingsTabs.INTERACTIONS, SettingsTabs.interactions(), "hand", SettingsTabs.BODIES,
				toggle("pushBodies", c.pushBodies, v -> c.pushBodies = v),
				toggle("bodyInteractions", c.bodyInteractions, tabs.share("bodyInteractions", KEY + "bodyInteractions", v -> c.bodyInteractions = v)),
				toggle("bodyInteractionsGuide", c.bodyInteractionsGuide, tabs.share("bodyInteractionsGuide", KEY + "bodyInteractionsGuide", v -> c.bodyInteractionsGuide = v)),
				toggle("bodyInteractionsOutline", c.bodyInteractionsOutline, tabs.share("bodyInteractionsOutline", KEY + "bodyInteractionsOutline", v -> c.bodyInteractionsOutline = v)),
				toggle("fightThroughBodies", c.fightThroughBodies, tabs.share("fightThroughBodies", KEY + "fightThroughBodies", v -> c.fightThroughBodies = v)));

		tabs.tab(300, section("gore"), "drop", SettingsTabs.LOOKS,
				toggle("blood", c.blood, v -> c.blood = v),
				toggle("dismemberment", c.dismemberment, v -> c.dismemberment = v));

		tabs.tab(310, section("arrows"), "arrow", SettingsTabs.LOOKS,
				toggle("stuckArrows", c.stuckArrows, v -> c.stuckArrows = v),
				toggle("stuckArrowsOnLiving", c.stuckArrowsOnLiving, v -> c.stuckArrowsOnLiving = v),
				arrowSync,
				arrowsNailBodies);

		tabs.tab(320, section("effects"), "sound", SettingsTabs.LOOKS,
				toggle("impactSounds", c.impactSounds, v -> c.impactSounds = v),
				toggle("impactParticles", c.impactParticles, v -> c.impactParticles = v));

		tabs.tab(400, section("deathCamera"), "camera", SettingsTabs.WORLD,
				toggle("deathCamera", c.deathCamera, v -> c.deathCamera = v),
				slider("deathCameraDistance", 3, 20, (int) Math.round(c.deathCameraDistance * 2.0),
						v -> Component.translatable(KEY + "blocks", String.format(Locale.ROOT, "%.1f", v / 2.0)), v -> c.deathCameraDistance = v / 2.0),
				toggle("deathCameraCircles", c.deathCameraCircles, v -> c.deathCameraCircles = v),
				toggle("playerBodyUntilRespawn", c.playerBodyUntilRespawn, v -> c.playerBodyUntilRespawn = v));

		tabs.tab(410, section("environment"), "world", SettingsTabs.WORLD,
				waterBehavior(c),
				toggle("lavaSink", c.lavaSink, v -> c.lavaSink = v),
				toggle("fallImpact", c.fallImpact, v -> c.fallImpact = v),
				toggle("throwRiders", c.throwRiders, v -> c.throwRiders = v));
	}

	@Override
	public void save() {
		ConfigStore.save(draft);
	}

	/** A number with its unit, in the form that number takes in the language picked. */
	private static Component count(String unit, int n) {
		String language = net.minecraft.client.Minecraft.getInstance().getLanguageManager().getSelected();
		return Component.translatable(KEY + unit + "." + com.frostfleee.lib.core.Plural.form(language, n), n);
	}

	private static Component section(String name) {
		return Component.translatable(KEY + "section." + name);
	}

	private static OptionInstance<Boolean> toggle(String name, boolean value, Consumer<Boolean> setter) {
		return OptionInstance.createBoolean(KEY + name, tooltip(name), value, setter::accept);
	}

	private static OptionInstance<Integer> slider(String name, int min, int max, int value, IntFunction<Component> label, IntConsumer setter) {
		return new OptionInstance<>(
				KEY + name,
				tooltip(name),
				(caption, v) -> Options.genericValueLabel(caption, label.apply(v)),
				Compat.intRange(min, max),
				Clamp.of(value, min, max),
				setter::accept);
	}

	private static OptionInstance<Integer> percent(String name, int min, int max, double value, DoubleConsumer setter) {
		return slider(name, min, max, (int) Math.round(value * 100.0), v -> Component.literal(v + "%"), v -> setter.accept(v / 100.0));
	}

	private static OptionInstance<RagdollConfig.Quality> quality(RagdollConfig c) {
		List<RagdollConfig.Quality> values = List.of(RagdollConfig.Quality.values());
		return new OptionInstance<>(
				KEY + "physicsQuality",
				tooltip("physicsQuality"),
				// The cycle button puts the caption in front itself: only the value here.
				(caption, v) -> Component.translatable(KEY + "physicsQuality." + v.name().toLowerCase(Locale.ROOT)),
				new OptionInstance.Enum<>(values, Codec.STRING.xmap(RagdollConfig.Quality::valueOf, RagdollConfig.Quality::name)),
				c.physicsQuality,
				v -> c.physicsQuality = v);
	}

	private static OptionInstance<WaterBehavior> waterBehavior(RagdollConfig c) {
		List<WaterBehavior> values = List.of(WaterBehavior.values());
		return new OptionInstance<>(
				KEY + "waterBehavior",
				tooltip("waterBehavior"),
				(caption, v) -> Component.translatable(KEY + "waterBehavior." + v.name().toLowerCase(Locale.ROOT)),
				new OptionInstance.Enum<>(values, Codec.STRING.xmap(WaterBehavior::valueOf, WaterBehavior::name)),
				c.waterBehavior,
				v -> c.waterBehavior = v);
	}

	private EditBox idList(String name, List<String> ids, Consumer<List<String>> setter) {
		EditBox box = new EditBox(net.minecraft.client.Minecraft.getInstance().font, 0, 0, LIST_WIDTH, 20, Component.translatable(KEY + name));
		box.setMaxLength(4096);
		box.setValue(String.join(", ", ids));
		box.setHint(Component.translatable(KEY + name + ".hint"));
		box.setTooltip(Tooltip.create(Component.translatable(KEY + name + ".tooltip")));
		box.setResponder(text -> setter.accept(RagdollConfig.splitIds(text)));
		// Shown in the settings screen as a grid of every mob, each with its two choices.
		com.frostfleee.lib.client.OreSettings.mobGrid(box, Component.translatable(KEY + name + ".in"), Component.translatable(KEY + name + ".out"),
				Component.translatable("frostfleeelib.settings.choice.death"));
		return box;
	}

	private static <T> OptionInstance.TooltipSupplier<T> tooltip(String name) {
		return OptionInstance.cachedConstantTooltip(Component.translatable(KEY + name + ".tooltip"));
	}
}
