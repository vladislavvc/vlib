package dev.vladislavvc.vlibsodium.mixin;

import net.caffeinemc.mods.sodium.client.gui.SodiumOptions;
import net.caffeinemc.mods.sodium.client.render.chunk.RenderSectionManager;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

// Fog occlusion skips chunks past the fog end. vlib keeps its data in the fog distances, so Sodium
// would read a tiny or huge end and cull the world, it stays off whatever the option says
@Mixin(value = RenderSectionManager.class, remap = false)
public abstract class RenderSectionManagerMixin {

    @Redirect(
            method = "getSearchDistance",
            at = @At(
                    value = "FIELD",
                    target = "Lnet/caffeinemc/mods/sodium/client/gui/SodiumOptions$PerformanceSettings;useFogOcclusion:Z"
            ),
            require = 0
    )
    private boolean vlibsodium$noFogOcclusion(SodiumOptions.PerformanceSettings settings) {
        return false;
    }
}
