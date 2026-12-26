package com.frostfleee.ragdolldeaths.neoforge;

import com.frostfleee.lib.client.RagdollClient;
import com.frostfleee.lib.client.ToggleKey;
import com.frostfleee.lib.client.RagdollSettings;
import com.frostfleee.ragdolldeaths.client.config.DeathsSettings;
import net.neoforged.api.distmarker.Dist;
import net.neoforged.fml.ModContainer;
import net.neoforged.fml.common.Mod;
import net.neoforged.fml.loading.FMLPaths;
import net.neoforged.neoforge.client.gui.IConfigScreenFactory;

/**
 * The NeoForge entrypoint: turns on the library's death ragdolls, with this mod's settings. Client only: on a server the
 * mod is never constructed.
 */
@Mod(value = "ragdolldeaths", dist = Dist.CLIENT)
public final class NeoForgeClient {
	public NeoForgeClient(ModContainer container) {
		RagdollClient.enableDeathRagdolls(FMLPaths.CONFIGDIR.get(), DeathsSettings.register());
		ToggleKey.add("ragdolldeaths");
		container.registerExtensionPoint(IConfigScreenFactory.class, (mod, parent) -> new RagdollSettings(parent));
	}
}
