package dev.vladislavvc.vlibsodium.mixin;

import com.mojang.blaze3d.systems.RenderSystem;
import com.mojang.renderpearl.api.buffers.GpuBuffer;
import com.mojang.renderpearl.api.buffers.GpuBufferSlice;
import com.mojang.renderpearl.api.commands.RenderPass;
import com.mojang.renderpearl.api.textures.GpuSampler;
import dev.vladislavvc.vlibsodium.VanillaTerrain;
import net.caffeinemc.mods.sodium.client.render.chunk.ChunkRenderMatrices;
import net.caffeinemc.mods.sodium.client.render.chunk.DefaultChunkRenderer;
import net.caffeinemc.mods.sodium.client.render.chunk.lists.ChunkRenderListIterable;
import net.caffeinemc.mods.sodium.client.render.chunk.terrain.TerrainRenderPass;
import net.caffeinemc.mods.sodium.client.render.viewport.CameraTransform;
import net.caffeinemc.mods.sodium.client.util.FogParameters;
import net.minecraft.client.renderer.oit.OitStage;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Unique;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

// binds the same buffers the vanilla terrain shader would get this frame
@Mixin(value = DefaultChunkRenderer.class, remap = false)
public abstract class DefaultChunkRendererMixin {

    @Inject(method = "render", at = @At("HEAD"))
    private void vlibsodium$bindVanillaBlocks(
            ChunkRenderMatrices matrices,
            ChunkRenderListIterable renderLists,
            TerrainRenderPass renderPass,
            CameraTransform camera,
            FogParameters fogParameters,
            boolean indexedRenderingEnabled,
            RenderPass pass,
            GpuSampler terrainSampler,
            GpuBufferSlice uniformData,
            GpuBuffer sectionTimeInfo,
            OitStage oitStage,
            CallbackInfo ci
    ) {
        vlibsodium$bind(pass, "Fog", RenderSystem.getShaderFog());
        vlibsodium$bind(pass, "Projection", RenderSystem.getProjectionMatrixBuffer());
        vlibsodium$bind(pass, "TerrainUniform", VanillaTerrain.terrainUniform);
        GpuBuffer globals = RenderSystem.getGlobalSettingsUniform();
        if (globals != null) {
            pass.setUniform("Globals", globals);
        }
    }

    @Unique
    private static void vlibsodium$bind(RenderPass pass, String name, GpuBufferSlice buffer) {
        if (buffer != null) {
            pass.setUniform(name, buffer);
        }
    }
}
