package com.frostfleee.ragdolldeaths.forge;

import com.frostfleee.lib.client.RagdollClient;
import com.frostfleee.lib.client.ToggleKey;
import com.frostfleee.lib.client.RagdollSettings;
import com.frostfleee.ragdolldeaths.client.config.DeathsSettings;
import net.minecraftforge.client.ConfigScreenHandler;
import net.minecraftforge.fml.javafmlmod.FMLJavaModLoadingContext;
import net.minecraftforge.fml.loading.FMLPaths;

/** The Forge client half for Forge 51 to 55 (Minecraft 1.21 to 1.21.5), which still use the older event bus. */
final class ForgeClient {
	private ForgeClient() {
	}

	static void init(FMLJavaModLoadingContext context) {
		RagdollClient.enableDeathRagdolls(FMLPaths.CONFIGDIR.get(), DeathsSettings.register());
		ToggleKey.add("ragdolldeaths");
		// Forge 51 (Minecraft 1.21) has this on ModLoadingContext only.
		net.minecraftforge.fml.ModLoadingContext.get().registerExtensionPoint(ConfigScreenHandler.ConfigScreenFactory.class,
				() -> new ConfigScreenHandler.ConfigScreenFactory((minecraft, parent) -> new RagdollSettings(parent)));
	}
}
