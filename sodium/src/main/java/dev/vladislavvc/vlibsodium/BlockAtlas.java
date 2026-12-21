package dev.vladislavvc.vlibsodium;

import com.mojang.renderpearl.api.textures.GpuTextureView;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.texture.TextureAtlas;
import net.minecraft.client.renderer.texture.TextureManager;
import net.minecraft.resources.Identifier;

import java.lang.reflect.Method;

// 26.3 hands the atlas out as an AbstractTexture (getTextureView), 26.4 as a TextureHandle (textureView).
// Only its size is needed, so the lookup is resolved once by name and works on both.
public final class BlockAtlas {
    private static final Method GET_TEXTURE;
    private static final Method VIEW;

    static {
        try {
            GET_TEXTURE = TextureManager.class.getMethod("getTexture", Identifier.class);
            Class<?> texture = GET_TEXTURE.getReturnType();
            Method view;
            try {
                view = texture.getMethod("textureView");
            } catch (NoSuchMethodException e) {
                view = texture.getMethod("getTextureView");
            }
            VIEW = view;
        } catch (ReflectiveOperationException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    private BlockAtlas() {
    }

    public static GpuTextureView view() {
        try {
            Object texture = GET_TEXTURE.invoke(Minecraft.getInstance().getTextureManager(), TextureAtlas.LOCATION_BLOCKS);
            return (GpuTextureView) VIEW.invoke(texture);
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException("Can't read the block atlas", e);
        }
    }
}
