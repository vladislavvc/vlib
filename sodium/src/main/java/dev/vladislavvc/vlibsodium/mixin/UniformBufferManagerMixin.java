package dev.vladislavvc.vlibsodium.mixin;

import com.mojang.blaze3d.systems.RenderSystem;
import com.mojang.renderpearl.api.textures.GpuTextureView;
import dev.vladislavvc.vlibsodium.BlockAtlas;
import dev.vladislavvc.vlibsodium.VanillaTerrain;
import net.caffeinemc.mods.sodium.client.render.chunk.ChunkRenderMatrices;
import net.caffeinemc.mods.sodium.client.render.chunk.UniformBufferManager;
import net.caffeinemc.mods.sodium.client.render.viewport.CameraTransform;
import net.caffeinemc.mods.sodium.client.util.FogParameters;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

// Sodium skips the vanilla chunk draw that fills TerrainUniform, so it's written next to Sodium's own globals
@Mixin(value = UniformBufferManager.class, remap = false)
public abstract class UniformBufferManagerMixin {

    @Inject(method = "update", at = @At("TAIL"))
    private void vlibsodium$writeTerrainUniform(ChunkRenderMatrices matrices, FogParameters fog, CameraTransform camera, CallbackInfo ci) {
        GpuTextureView atlas = BlockAtlas.view();
        VanillaTerrain.terrainUniform = RenderSystem.getDynamicUniforms()
                .writeTerrainTransform(matrices.modelView(), atlas.getWidth(0), atlas.getHeight(0));
    }
}
