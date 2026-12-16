<div align="center">

<img src="docs/logo.png" alt="vlib" width="560">

**FOV · Roll · Shake · View lock**<br>
Vanilla Minecraft 26.4, data pack + resource pack, no mods

[Русский](#русский) · [English](#english)

| FOV | Roll |
|:---:|:---:|
| <img src="docs/fov.gif" width="400"> | <img src="docs/roll.gif" width="400"> |
| **Shake** | **View lock** |
| <img src="docs/shake.gif" width="400"> | <img src="docs/view_lock.gif" width="400"> |

</div>

---

## Русский

Лёгкий фреймворк камеры для ванильного Minecraft 26.4: **FOV**, **Roll** (крен), **Shake** (покачивание и удары) и **замок взгляда**. Датапак и ресурспак, без модов.

### Установка
- скачайте `vlib-datapack.zip` и `vlib-resourcepack.zip` из [Releases](../../releases) (или возьмите папки `datapack` и `resourcepack` из репозитория);
- датапак положите в `datapacks` мира;
- ресурспак положите в `resourcepacks` и включите;
- версии: Minecraft 26.4 (Vulkan), pack_format ресурспака 104, датапака 129.

### Команды

**FOV**
| Команда | Что делает |
|---|---|
| `function vlib:fov/set {fov:50}` | сразу |
| `function vlib:fov/frame {fov:50}` | один кадр анимации за тик, клиент сглаживает между ними |
| `function vlib:fov/set_interpolate {fov:50}` | плавно, со скоростью и ускорением |
| `function vlib:fov/set_speed {speed:15}`, `function vlib:fov/set_acceleration {accel:2}` | настройки плавного перехода |
| `function vlib:fov/set_default {fov:70}` | значение покоя |
| `function vlib:fov/reset` | вернуть ванильный FOV |

**Roll**
| Команда | Что делает |
|---|---|
| `function vlib:roll/set {roll:10}` | сразу, в градусах, от -180 до 180 |
| `function vlib:roll/frame {roll:10}` | кадр анимации за тик |
| `function vlib:roll/set_interpolate {roll:10}` | плавно |
| `function vlib:roll/reset` | убрать крен |

**Shake**
| Команда | Что делает |
|---|---|
| `function vlib:shake/set {strength:1, speed:1}` | камера постоянно слегка плавает (сила 1 даёт около 0.6° крена и 0.4° качания головы, при скорости 1 одно качание длится около 3 с) |
| `function vlib:shake/pulse {strength:3, time:10}` | удар: резкая дрожь, затухает за `time` тиков |
| `function vlib:shake/reset` | плавно погасить |
| `function vlib:shake/stop` | оборвать сразу |
| `function vlib:shake/camera` | то же покачивание для камеры катсцены: функция выполняется от сущности-камеры после того, как ей выставлена поза |

**Замок взгляда**
| Команда | Что делает |
|---|---|
| `function vlib:view/lock` | мир рисуется с фиксированного направления, что бы ни делала голова |
| `function vlib:view/unlock` | обратно |
| `execute as <text_display> run function vlib:view/see_through/add` | текст `see_through` этого дисплея тоже закрепляется |
| `execute as <text_display> run function vlib:view/see_through/remove` | обратно |

Направление задаётся `VLIB_LOCK_YAW` и `VLIB_LOCK_PITCH` в `assets/vlib/shaders/include/view_lock.glsl` (по умолчанию 0 и 0).

Пример использования: меню с курсором. Взгляд залочен, картинка стоит на месте, а голова игрока при этом всё так же крутится мышью. Если каждый тик считывать поворот головы и сравнивать с прошлым тиком, разница и есть движение мыши, из неё получается курсор. Голову после этого можно вернуть обратно относительным `rotate`, чтобы она не уходила далеко.

### Как это работает
Датапак пишет числа в дистанции тумана через world clocks и timelines, ресурспак читает их в шейдерах из блока Fog и строит из них матрицу проекции (FOV и крен), а при замке подменяет матрицу вида. Настоящий туман остаётся ванильным: перед расчётом тумана шейдеры подставляют обратно ванильные дистанции.

### Ресурспак переписывает небо
Ванильные солнце, луна, звёзды и закатный веер рисуются конвейерами без блока Fog. Значит, они не получают FOV и крен vlib: при повороте и крене камеры светила «уезжают» относительно мира, звёзды рвутся, закат висит не там. Поэтому ресурспак заменяет их своими:

| Что | Файл | Что сделано |
|---|---|---|
| Небо | `minecraft/shaders/core/sky.vsh`, `sky.fsh` | верхний диск неба становится полноэкранным проходом, луч взгляда строится из той же матрицы, что и у мира. В нём рисуются градиент, звёзды, солнце, луна с 8 фазами и закатное свечение |
| Звёзды | `minecraft/shaders/core/stars.fsh` | ванильные звёзды выключены |
| Солнце и луна | `minecraft/textures/environment/celestial/*` | прозрачные текстуры, ванильные светила не видны |
| Закат | `data/vlib/timeline/fov/marker_overworld.json` | таймлайн глушит `sunrise_sunset_color`, закат рисует `sky.fsh` |

Время суток шейдер берёт из того же маркера в тумане, который ставит датапак, так что солнце и луна идут как в ванилле. В Незере, Энде, под водой и без датапака небо ванильное. Звёзды можно выключить: `#define VLIB_SKY_STARS 0` в `sky.fsh`.

### Совместимость с другими паками
Если ваш пак переопределяет `fog.glsl`, `projection.glsl`, `dynamictransforms.glsl`, `terrainglobals.glsl` или файлы неба выше, их надо слить. Главное здесь строки `#include <vlib:...>` и переименованные матрицы.

### Ограничения
- **«Эффекты поля зрения» (FOV Effects) должны стоять на 100%**, иначе рука и мир разъедутся. Пока FOV vlib активен, эффекты поля зрения (бег, скорость, вода) визуально не работают: FOV задаётся абсолютно.
- Гизмо мода Axiom остаются с исходными FOV и креном.
- Шейдеру приходится перезаписывать ванильные файлы неба, светил и звёзд, иначе при повороте камеры будут артефакты (см. раздел выше).
- В рыхлом снегу, лаве, при слепоте, тьме и тумане босса эффекты камеры не работают: shake, замок, FOV и roll. Эти состояния полностью перезаписывают туман, через который идут данные.
- Эффекты камеры общие для всех игроков: канал один на мир.
- При замке взгляда рука и предмет во второй руке двигаются с настоящей головой, пока их лучше скрывать. Текст `see_through` (text display с `see_through:1b`) закрепляется, только если дисплей добавлен через `vlib:view/see_through/add`: в его проходе нет тумана, поэтому пока замок включён, vlib ставит дисплею `text_opacity` 253 (метка для шейдера), а после возвращает 255. Такой дисплей должен быть непрозрачным, FOV и крен к нему не применяются, фон лучше убрать (`background:0`), он не закрепляется. Ники игроков сквозь стены не закрепляются.

Если у вас есть идеи, как обойти эти ограничения, пишите в issues или присылайте PR, буду рад.

### Лицензия
[MIT No Attribution (MIT-0)](LICENSE), © 2026 vladislavvc. Бери, меняй, вставляй в свои карты и паки как угодно, указывать автора не обязательно. Но если упомянете, то мне будет приятно.

---

## English

A lightweight camera framework for vanilla Minecraft 26.4: **FOV**, **Roll**, **Shake** and a **view lock**. A data pack and a resource pack, no mods.

### Install
- grab `vlib-datapack.zip` and `vlib-resourcepack.zip` from [Releases](../../releases) (or the `datapack` and `resourcepack` folders from the repo)
- put the data pack into the world's `datapacks` folder
- put the resource pack into `resourcepacks` and enable it
- built for Minecraft 26.4 (Vulkan), resource pack format 104, data pack format 129

### Commands

**FOV**
| Command | What it does |
|---|---|
| `function vlib:fov/set {fov:50}` | instant |
| `function vlib:fov/frame {fov:50}` | one animation frame per tick, the client blends between them |
| `function vlib:fov/set_interpolate {fov:50}` | smooth move with speed and acceleration |
| `function vlib:fov/set_speed {speed:15}`, `function vlib:fov/set_acceleration {accel:2}` | smooth move settings |
| `function vlib:fov/set_default {fov:70}` | the rest value |
| `function vlib:fov/reset` | back to vanilla |

**Roll**
| Command | What it does |
|---|---|
| `function vlib:roll/set {roll:10}` | instant, degrees from -180 to 180 |
| `function vlib:roll/frame {roll:10}` | one animation frame per tick |
| `function vlib:roll/set_interpolate {roll:10}` | smooth |
| `function vlib:roll/reset` | no roll |

**Shake**
| Command | What it does |
|---|---|
| `function vlib:shake/set {strength:1, speed:1}` | the camera keeps floating a little (strength 1 is about 0.6° of roll and 0.4° of head sway, speed 1 is one sway in about 3 s) |
| `function vlib:shake/pulse {strength:3, time:10}` | a hit, fast jitter that fades out over `time` ticks |
| `function vlib:shake/reset` | fade out |
| `function vlib:shake/stop` | cut it |
| `function vlib:shake/camera` | the same sway for a cutscene camera: runs as the camera entity, after its pose is set |

**View lock**
| Command | What it does |
|---|---|
| `function vlib:view/lock` | the world is drawn from a fixed direction, whatever the head does |
| `function vlib:view/unlock` | back to normal |
| `execute as <text_display> run function vlib:view/see_through/add` | this display's `see_through` text is locked too |
| `execute as <text_display> run function vlib:view/see_through/remove` | back to normal |

The direction is `VLIB_LOCK_YAW` and `VLIB_LOCK_PITCH` in `assets/vlib/shaders/include/view_lock.glsl` (0 and 0 by default).

Example use: a menu with a cursor. The view is locked and the picture doesn't move, but the player's head still turns with the mouse. Read the head rotation every tick and compare it with the previous tick, the difference is the mouse movement, and that drives the cursor. The head can then be turned back with a relative `rotate` so it doesn't drift off.

### How it works
The data pack writes numbers into fog distances through world clocks and timelines. The resource pack reads them back from the Fog block in the shaders and builds the projection from them (FOV and roll), and swaps the view matrix while the lock is on. Real fog stays vanilla, the shaders put the vanilla distances back before doing any fog math.

### The resource pack replaces the sky
Vanilla draws the sun, moon, stars and the sunset fan with pipelines that have no Fog block. They never get the vlib FOV and roll, so when the camera turns and rolls they slide away from the world, stars tear and the sunset sits in the wrong place. So the pack draws its own:

| What | File | What changed |
|---|---|---|
| Sky | `minecraft/shaders/core/sky.vsh`, `sky.fsh` | the top sky disc becomes a full screen pass with a view ray built from the same matrix as the world. It draws the gradient, stars, sun, the moon with 8 phases and the sunset glow |
| Stars | `minecraft/shaders/core/stars.fsh` | vanilla stars are off |
| Sun and moon | `minecraft/textures/environment/celestial/*` | empty textures, the vanilla ones are hidden |
| Sunset | `data/vlib/timeline/fov/marker_overworld.json` | the timeline mutes `sunrise_sunset_color`, `sky.fsh` draws the sunset |

The time of day comes from the same fog marker the data pack sets, so the sun and moon move like in vanilla. The Nether, the End, under water and without the data pack the sky is vanilla. Stars can be turned off with `#define VLIB_SKY_STARS 0` in `sky.fsh`.

### Combining with other packs
If your pack overrides `fog.glsl`, `projection.glsl`, `dynamictransforms.glsl`, `terrainglobals.glsl` or the sky files above, merge them. The important bits are the `#include <vlib:...>` lines and the renamed matrices.

### Limitations
- **FOV Effects have to be at 100%**, otherwise the hand and the world drift apart. While the vlib FOV is on, FOV effects (sprinting, speed, water) don't show: the FOV is absolute.
- Axiom gizmos keep the original FOV and roll.
- The pack has to overwrite the vanilla sky, sun, moon and star files, otherwise they glitch when the camera turns (see above).
- In powder snow, lava, blindness, darkness and boss fog the camera effects don't work: shake, lock, FOV and roll. Those states overwrite the fog the data goes through.
- Camera effects are shared by every player: there's one channel per world.
- With the view lock on, the first person hand and the offhand item move with the real head, hide them for now. `see_through` text (text displays with `see_through:1b`) is locked only on displays added with `vlib:view/see_through/add`: its pass has no fog, so while the lock is on vlib sets their `text_opacity` to 253 (the mark the shader reads) and back to 255 after. Keep such displays fully opaque; FOV and roll don't apply to them, and their background isn't locked, so `background:0` is best. Player nametags seen through walls aren't locked.

If you have ideas on how to get around any of these, open an issue or send a PR, I'd be glad to see them.

### License
[MIT No Attribution (MIT-0)](LICENSE), © 2026 vladislavvc. Use it, change it, ship it in your maps and packs however you like, no credit required. But if you do mention me, I'll be glad.
