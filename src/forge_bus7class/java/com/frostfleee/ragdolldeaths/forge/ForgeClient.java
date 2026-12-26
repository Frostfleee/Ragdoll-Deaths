package com.frostfleee.ragdolldeaths.forge;

import com.frostfleee.lib.client.RagdollClient;
import com.frostfleee.lib.client.ToggleKey;
import com.frostfleee.lib.client.RagdollSettings;
import com.frostfleee.ragdolldeaths.client.config.DeathsSettings;
import net.minecraftforge.client.ConfigScreenHandler;
import net.minecraftforge.fml.javafmlmod.FMLJavaModLoadingContext;
import net.minecraftforge.fml.loading.FMLPaths;

/** The Forge client half for Forge 56 to 58 (Minecraft 1.21.6 to 1.21.8): the new event bus, whose events are still classes. */
final class ForgeClient {
	private ForgeClient() {
	}

	static void init(FMLJavaModLoadingContext context) {
		RagdollClient.enableDeathRagdolls(FMLPaths.CONFIGDIR.get(), DeathsSettings.register());
		ToggleKey.add("ragdolldeaths");
		context.registerExtensionPoint(ConfigScreenHandler.ConfigScreenFactory.class,
				() -> new ConfigScreenHandler.ConfigScreenFactory((minecraft, parent) -> new RagdollSettings(parent)));
	}
}
