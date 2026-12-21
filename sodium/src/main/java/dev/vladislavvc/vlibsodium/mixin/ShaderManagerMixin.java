package dev.vladislavvc.vlibsodium.mixin;

import com.google.common.collect.ImmutableMap;
import com.mojang.renderpearl.api.pipeline.ShaderType;
import dev.vladislavvc.vlibsodium.VanillaTerrain;
import net.minecraft.client.renderer.ShaderManager;
import net.minecraft.resources.Identifier;
import net.minecraft.server.packs.resources.Resource;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

import java.io.IOException;

// swaps the source of Sodium's terrain shaders while they're read, the pipelines stay Sodium's
@Mixin(ShaderManager.class)
public abstract class ShaderManagerMixin {

    @Redirect(
            method = "loadShader",
            at = @At(
                    value = "INVOKE",
                    target = "Lnet/minecraft/server/packs/resources/Resource;readAllAsString()Ljava/lang/String;"
            )
    )
    private static String vlibsodium$loadTerrainShader(
            Resource resource,
            Identifier location,
            Resource sameResource,
            ShaderType type,
            ImmutableMap.Builder<?, String> output
    ) throws IOException {
        return VanillaTerrain.load(location, resource, type);
    }
}
