package dev.vladislavvc.vlibsodium.mixin;

import com.mojang.renderpearl.api.pipeline.BindGroupLayout;
import com.mojang.renderpearl.api.pipeline.UniformType;
import net.caffeinemc.mods.sodium.client.render.chunk.shader.SodiumTerrainPipelines;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

// Sodium's terrain pipeline only knows its own u_Globals block, the vanilla terrain shader needs these four
@Mixin(value = SodiumTerrainPipelines.class, remap = false)
public abstract class SodiumTerrainPipelinesMixin {

    @Redirect(
            method = "<clinit>",
            at = @At(
                    value = "INVOKE",
                    target = "Lcom/mojang/renderpearl/api/pipeline/BindGroupLayout$Builder;build()Lcom/mojang/renderpearl/api/pipeline/BindGroupLayout;",
                    ordinal = 0
            )
    )
    private static BindGroupLayout vlibsodium$addVanillaBlocks(BindGroupLayout.Builder builder) {
        return builder
                .withUniform("Fog", UniformType.UNIFORM_BUFFER)
                .withUniform("Globals", UniformType.UNIFORM_BUFFER)
                .withUniform("Projection", UniformType.UNIFORM_BUFFER)
                .withUniform("TerrainUniform", UniformType.UNIFORM_BUFFER)
                .build();
    }
}
