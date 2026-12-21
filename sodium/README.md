<p align="center"><img src="src/main/resources/assets/vlib-sodium/icon_512.png" width="160"></p>

**English** · [Русский](#русский)

## English

**vlib for Sodium** makes Sodium draw terrain with a resource pack's vanilla terrain shader.

Sodium replaces the vanilla chunk renderer and shades blocks with its own shader, so a pack that edits `core/terrain` (or the shader includes: fog, projection and so on) never reaches the terrain. For [vlib](https://github.com/vladislavvc/vlib) that means FOV, roll, shake and the view lock move everything but the world. This mod fixes that: Sodium still builds, culls and draws the chunks, but the vertex and fragment code comes from the pack.

- nothing to set up, it turns itself on when the active pack changes `core/terrain` or `shaders/include`, and does nothing otherwise
- any pack that works on vanilla terrain can use it, not only vlib
- Sodium's normal OIT, culling and chunk fade keep working
- a pack that ships its own Sodium shaders (`assets/sodium/shaders`) stays in charge, the mod leaves it alone
- fog occlusion is kept off while it's active: vlib hides its data in the fog distances, and Sodium would cull the world by them

Minecraft 26.3 and 26.4 (a separate file for each), Fabric, Sodium 0.9.2 or newer. Client side only.

### Known limits
- the swapped shader runs on Sodium's vertex data, so a pack that relies on the vanilla vertex format itself (custom attributes, for example) won't work
- FPS can be a bit lower than with Sodium's own shader, most of all on small maps
- Sodium's own options for fog occlusion are ignored while a pack is active

### Building
`./gradlew build -Ptarget=26.4` or `-Ptarget=26.3`, the jar ends up in `build/libs`. Needs JDK 25.

### Credits and license
The way the extra uniform blocks are added to Sodium's terrain pipeline follows [Sodium Core Shader Support](https://github.com/lni-dev/SodiumCoreShaderSupport) by LinusDev (Apache 2.0). This mod is MIT-0.

## Русский

**vlib for Sodium** заставляет Sodium рисовать землю шейдером из ресурспака, то есть ванильным `core/terrain`.

Sodium заменяет ванильный рендер чанков и закрашивает блоки своим шейдером, поэтому пак, который правит `core/terrain` (или include-файлы шейдеров: туман, проекцию и т. д.), до земли не доходит. Для [vlib](https://github.com/vladislavvc/vlib) это значит, что FOV, крен, тряска и замок взгляда двигают всё, кроме мира. Мод это чинит: чанки по-прежнему строит, отсекает и рисует Sodium, но код вершинного и фрагментного шейдера берётся из пака.

- ничего настраивать не нужно, мод включается сам, когда активный пак меняет `core/terrain` или `shaders/include`, а иначе ничего не делает
- подойдёт любому паку, который работает с ванильной землёй, не только vlib
- обычный OIT, отсечение и плавное появление чанков в Sodium продолжают работать
- пак со своими шейдерами для Sodium (`assets/sodium/shaders`) остаётся главным, мод его не трогает
- fog occlusion пока мод активен выключен: vlib прячет данные в дистанциях тумана, и Sodium по ним отсёк бы мир

Minecraft 26.3 и 26.4 (отдельный файл под каждую), Fabric, Sodium 0.9.2 и новее. Только клиент.

### Ограничения
- подменённый шейдер работает на вершинных данных Sodium, так что пак, который опирается на сам ванильный формат вершин (например, свои атрибуты), не заработает
- FPS может быть немного ниже, чем с родным шейдером Sodium, сильнее всего на маленьких картах
- настройка fog occlusion в Sodium игнорируется, пока пак активен

### Сборка
`./gradlew build -Ptarget=26.4` или `-Ptarget=26.3`, jar окажется в `build/libs`. Нужен JDK 25.

### Авторы и лицензия
То, как в террейн-пайплайн Sodium добавляются дополнительные uniform-блоки, повторяет [Sodium Core Shader Support](https://github.com/lni-dev/SodiumCoreShaderSupport) от LinusDev (Apache 2.0). Лицензия мода: MIT-0.
