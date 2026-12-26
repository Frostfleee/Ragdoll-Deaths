package com.frostfleee.ragdolldeaths.fabric;

import com.frostfleee.lib.client.RagdollClient;
import com.frostfleee.lib.client.ToggleKey;
import com.frostfleee.ragdolldeaths.client.config.DeathsSettings;
import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.loader.api.FabricLoader;

/** The Fabric and Quilt entrypoint: turns on the library's death ragdolls, with this mod's settings. */
public final class FabricClient implements ClientModInitializer {
	@Override
	public void onInitializeClient() {
		RagdollClient.enableDeathRagdolls(FabricLoader.getInstance().getConfigDir(), DeathsSettings.register());
		ToggleKey.add("ragdolldeaths");
	}
}
