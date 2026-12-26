package com.frostfleee.ragdolldeaths.forge;

import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.fml.common.Mod;
import net.minecraftforge.fml.javafmlmod.FMLJavaModLoadingContext;
import net.minecraftforge.fml.loading.FMLEnvironment;

/** The Forge entrypoint. Does nothing on a dedicated server; the client half lives in ForgeClient. */
@Mod("ragdolldeaths")
public final class ForgeMod {
	/** Forge for Minecraft 1.21 (51.x) can only create a mod this way; later versions use the constructor below. */
	public ForgeMod() {
		this(context());
	}

	/** Forge 67 (Minecraft 26.4) has no such method, and never needs it: looked up by name, so that this class compiles there too. */
	private static FMLJavaModLoadingContext context() {
		try {
			return (FMLJavaModLoadingContext) FMLJavaModLoadingContext.class.getMethod("get").invoke(null);
		} catch (ReflectiveOperationException e) {
			throw new IllegalStateException(e);
		}
	}

	public ForgeMod(FMLJavaModLoadingContext context) {
		if (FMLEnvironment.dist == Dist.CLIENT) {
			ForgeClient.init(context);
		}
	}
}
