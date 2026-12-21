package dev.vladislavvc.vlibsodium.mixin;

import dev.vladislavvc.vlibsodium.VanillaTerrain;
import net.caffeinemc.mods.sodium.client.checks.ResourcePackScanner;
import net.minecraft.server.packs.resources.ResourceManager;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

// "The resource pack replaces terrain shaders, which are not supported" isn't true anymore
@Mixin(value = ResourcePackScanner.class, remap = false)
public abstract class ResourcePackScannerMixin {

    @Inject(method = "checkIfCoreShaderLoaded", at = @At("HEAD"), cancellable = true, require = 0)
    private static void vlibsodium$skipWhenSupported(ResourceManager resources, CallbackInfo ci) {
        if (VanillaTerrain.active) {
            ci.cancel();
        }
    }
}
