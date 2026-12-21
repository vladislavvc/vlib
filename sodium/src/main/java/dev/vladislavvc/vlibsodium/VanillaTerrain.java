package dev.vladislavvc.vlibsodium;

import com.mojang.renderpearl.api.buffers.GpuBufferSlice;
import com.mojang.renderpearl.api.pipeline.ShaderType;
import net.minecraft.client.Minecraft;
import net.minecraft.resources.Identifier;
import net.minecraft.server.packs.resources.Resource;
import net.minecraft.server.packs.resources.ResourceManager;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

// Sodium keeps its meshes, culling and draw calls, but when a resource pack changes the vanilla terrain
// shaders its terrain is drawn with minecraft:core/terrain instead of Sodium's own shader.
// The vertex shader gets Sodium's unpacking code in front and reads the usual Position, Color, UV0, UV2,
// ChunkPosition and ChunkVisibility. The pack doesn't have to know about Sodium at all.
public final class VanillaTerrain {
    private static final Logger LOGGER = LoggerFactory.getLogger("vlib-sodium");

    public static final Identifier SODIUM_VERTEX = Identifier.fromNamespaceAndPath("sodium", "shaders/blocks/block_layer_opaque.vsh");
    public static final Identifier SODIUM_FRAGMENT = Identifier.fromNamespaceAndPath("sodium", "shaders/blocks/block_layer_opaque.fsh");
    private static final Identifier VERTEX = Identifier.withDefaultNamespace("shaders/core/terrain.vsh");
    private static final Identifier FRAGMENT = Identifier.withDefaultNamespace("shaders/core/terrain.fsh");

    // #version and #extension have to stay first
    private static final Pattern HEADER = Pattern.compile("(?m)^[ \\t]*#(?:version|extension)\\b.*$");
    private static final Pattern MAIN = Pattern.compile("(?m)^[ \\t]*void[ \\t]+main[ \\t]*\\([^)]*\\)");
    private static final Pattern VERTEX_INPUT = Pattern.compile(
            "(?m)^[ \\t]*(?:layout[ \\t]*\\([^)]*\\)[ \\t]*)?in[ \\t]+\\w+[ \\t]+(?:Position|Color|UV0|UV2|ChunkPosition|ChunkVisibility|BufferStartOffsets)[ \\t]*;");
    // 26.4 reads the vertices from a buffer inside the shader instead of taking them as attributes
    private static final Pattern TERRAIN_BUFFER = Pattern.compile(
            "(?m)^[ \\t]*uniform[ \\t]+usamplerBuffer[ \\t]+TerrainVertexBuffer[ \\t]*;[ \\t]*$");
    private static final Pattern DECODE_VERTEX = Pattern.compile("(?m)^[ \\t]*\\w+[ \\t]+decodeVertex[ \\t]*\\(");
    // what Sodium's shader declares for its own outputs, the vanilla shader brings its own
    private static final Pattern SODIUM_ONLY = Pattern.compile(
            "(?m)^[ \\t]*(?:layout[ \\t]*\\([^)]*\\)[ \\t]*(?:flat[ \\t]+)?out\\b|uniform[ \\t]+sampler2D[ \\t]+u_LightTex\\b|#include[ \\t]*<sodium:fog\\.glsl>).*$");
    private static final String[] SODIUM_NAMES = {
            "sodium:chunk_vertex.glsl", "u_RegionOffset", "u_SectionTimeInfo", "u_RegionID", "u_CurrentTime",
            "u_FadePeriodInv", "_get_draw_translation", "_draw_id", "_vert_init"
    };

    private static final String DEFINES = """

            #define MULTIDRAW_TERRAIN
            #define Sampler0 u_BlockTex
            #define Sampler2 u_LightTex
            """;

    // Sodium has unpacked the vertex already, so the vanilla call just hands the globals back
    private static final String DECODED = """
            #define decodeVertex(vertexBuffer, bufferOffsets, vertexId) VertexData(Position, Color, UV0, UV2)
            """;

    // this frame's vanilla TerrainUniform block: model view matrix and block atlas size
    public static GpuBufferSlice terrainUniform;

    // whether the last resource reload put the vanilla shader on Sodium's terrain
    public static volatile boolean active;

    private VanillaTerrain() {
    }

    public static String load(Identifier location, Resource resource, ShaderType type) throws IOException {
        String source = resource.readAllAsString();
        boolean vertex = type == ShaderType.VERTEX && SODIUM_VERTEX.equals(location);
        boolean fragment = type == ShaderType.FRAGMENT && SODIUM_FRAGMENT.equals(location);
        if (!vertex && !fragment) {
            return source;
        }
        ResourceManager resources = Minecraft.getInstance().getResourceManager();
        active = false;
        if (!packChangesTerrain(resources) || packHasSodiumShaders(resources)) {
            return source;
        }
        // both shaders have to come from the same side, so each one checks both
        Optional<String> vsh = vertexShader(resources);
        Optional<String> fsh = read(resources, FRAGMENT).flatMap(VanillaTerrain::withDefines);
        if (vsh.isEmpty() || fsh.isEmpty()) {
            LOGGER.warn("Sodium's or the vanilla terrain shader doesn't look like expected, terrain keeps Sodium's shader");
            return source;
        }
        active = true;
        if (vertex) {
            LOGGER.info("Drawing Sodium's terrain with the resource pack's vanilla terrain shader");
        }
        return vertex ? vsh.get() : fsh.get();
    }

    private static boolean packChangesTerrain(ResourceManager resources) {
        return fromPack(resources, VERTEX) || fromPack(resources, FRAGMENT)
                || resources.listResources("shaders/include", id -> id.getNamespace().equals("minecraft"))
                .values().stream().anyMatch(resource -> !resource.sourcePackId().equals("vanilla"));
    }

    private static boolean fromPack(ResourceManager resources, Identifier location) {
        return resources.getResource(location).map(resource -> !resource.sourcePackId().equals("vanilla")).orElse(false);
    }

    // a pack made for Sodium on purpose stays in charge
    private static boolean packHasSodiumShaders(ResourceManager resources) {
        return resources.getResourceStack(SODIUM_VERTEX).size() > 1 || resources.getResourceStack(SODIUM_FRAGMENT).size() > 1;
    }

    private static Optional<String> read(ResourceManager resources, Identifier location) {
        return resources.getResource(location).flatMap(resource -> {
            try {
                return Optional.of(resource.readAllAsString());
            } catch (IOException e) {
                LOGGER.warn("Can't read {}", location, e);
                return Optional.empty();
            }
        });
    }

    private static int headerEnd(String source) {
        Matcher header = HEADER.matcher(source);
        int end = -1;
        while (header.find()) {
            end = header.end();
        }
        return end;
    }

    private static Optional<String> withDefines(String source) {
        int header = headerEnd(source);
        if (header < 0) {
            return Optional.empty();
        }
        return Optional.of(source.substring(0, header) + DEFINES + source.substring(header));
    }

    private static Optional<String> vertexShader(ResourceManager resources) {
        Optional<String> sodium = read(resources, SODIUM_VERTEX);
        Optional<String> vanilla = read(resources, VERTEX);
        if (sodium.isEmpty() || vanilla.isEmpty()) {
            return Optional.empty();
        }
        return vertexShader(sodium.get(), vanilla.get());
    }

    public static Optional<String> vertexShader(String sodium, String vanilla) {
        for (String name : SODIUM_NAMES) {
            if (!sodium.contains(name)) {
                return Optional.empty();
            }
        }
        Matcher sodiumMain = MAIN.matcher(sodium);
        int header = headerEnd(vanilla);
        if (!sodiumMain.find() || !MAIN.matcher(vanilla).find() || header < 0) {
            return Optional.empty();
        }
        // everything Sodium declares before main(): its uniforms and the vertex unpacking
        String unpacking = SODIUM_ONLY.matcher(sodium.substring(headerEnd(sodium), sodiumMain.start())).replaceAll("");
        String translation = "u_RegionOffset + _get_draw_translation(_draw_id)"
                + (sodium.contains("u_CameraOffset") ? " - u_CameraOffset" : "");

        String body = VERTEX_INPUT.matcher(vanilla.substring(header)).replaceAll("");
        body = MAIN.matcher(body).replaceFirst("void vanilla_terrain_main()");
        boolean pulled = vanilla.contains("TerrainVertexBuffer");
        if (pulled) {
            body = TERRAIN_BUFFER.matcher(body).replaceAll("");
            Optional<String> withoutDecoder = replaceFunction(body, DECODE_VERTEX, DECODED);
            if (withoutDecoder.isEmpty()) {
                return Optional.empty();
            }
            body = withoutDecoder.get();
        }

        // the light is an ivec2 in 26.3 and a vec2 in 0..1 in 26.4, where the vanilla decoder hands out a vec2
        String lightType = pulled ? "vec2" : "ivec2";
        String light = pulled ? "vec2(ivec2(a_LightAndData.xy) - 8) / 255.0" : "ivec2(a_LightAndData.xy) - 8";
        String globals = """

                #include <minecraft:globals.glsl>

                vec3 Position;
                vec4 Color;
                vec2 UV0;
                %s UV2;
                ivec3 ChunkPosition;
                float ChunkVisibility;

                """.formatted(lightType);

        return Optional.of(vanilla.substring(0, header) + DEFINES + globals + unpacking + body + """


                void main() {
                    _vert_init();
                    Position = _vert_position;
                    Color = _vert_color;
                    // Sodium moves the corners one step towards the quad's middle and shifts the light by half a texel
                    UV0 = _vert_tex_diffuse_coord + _vert_tex_diffuse_coord_bias / float(TEXTURE_MAX_COORD);
                    UV2 = %s;
                    vec3 sectionOffset = %s;
                    ChunkPosition = CameraBlockPos + ivec3(round(sectionOffset - CameraOffset));
                    int sectionTime = texelFetch(u_SectionTimeInfo, int(u_RegionID * 256u + _draw_id)).r;
                    ChunkVisibility = sectionTime < 0 ? 1.0 : clamp(float(u_CurrentTime - sectionTime) * u_FadePeriodInv, 0.0, 1.0);
                    vanilla_terrain_main();
                }
                """.formatted(light, translation));
    }

    // cuts a function out by its signature and the matching closing brace, and puts something else there
    private static Optional<String> replaceFunction(String source, Pattern signature, String replacement) {
        Matcher match = signature.matcher(source);
        if (!match.find()) {
            return Optional.empty();
        }
        int open = source.indexOf('{', match.end());
        if (open < 0) {
            return Optional.empty();
        }
        int depth = 0;
        for (int i = open; i < source.length(); i++) {
            char c = source.charAt(i);
            if (c == '{') {
                depth++;
            } else if (c == '}' && --depth == 0) {
                return Optional.of(source.substring(0, match.start()) + replacement + source.substring(i + 1));
            }
        }
        return Optional.empty();
    }
}
