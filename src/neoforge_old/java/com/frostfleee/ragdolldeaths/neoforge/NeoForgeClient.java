package com.frostfleee.ragdolldeaths.neoforge;

import com.frostfleee.lib.client.RagdollClient;
import com.frostfleee.lib.client.ToggleKey;
import com.frostfleee.lib.client.RagdollSettings;
import com.frostfleee.ragdolldeaths.client.config.DeathsSettings;
import net.neoforged.fml.ModContainer;
import net.neoforged.fml.common.Mod;
import net.neoforged.fml.loading.FMLPaths;

/**
 * The client entrypoint for NeoForge 20.2 to 20.4: turns on the library's death ragdolls, with this mod's settings.
 */
@Mod("ragdolldeaths")
public final class NeoForgeClient {
	public NeoForgeClient(ModContainer container) {
		RagdollClient.enableDeathRagdolls(FMLPaths.CONFIGDIR.get(), DeathsSettings.register());
		ToggleKey.add("ragdolldeaths");
		net.neoforged.fml.ModLoadingContext.get().registerExtensionPoint(net.neoforged.neoforge.client.ConfigScreenHandler.ConfigScreenFactory.class,
				() -> new net.neoforged.neoforge.client.ConfigScreenHandler.ConfigScreenFactory((minecraft, parent) -> new RagdollSettings(parent)));
	}
}
