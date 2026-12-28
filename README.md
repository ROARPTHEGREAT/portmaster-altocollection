<div align="center">

# The Alto Collection

**Alto's Adventure and Alto's Odyssey in one port**

A [PortMaster](https://portmaster.games) port by [ROARPTHEGREAT](https://github.com/ROARPTHEGREAT)

[![Latest release](https://img.shields.io/github/v/release/ROARPTHEGREAT/portmaster-altocollection?style=flat-square&label=release&color=2ea44f)](https://github.com/ROARPTHEGREAT/portmaster-altocollection/releases/latest) [![Downloads](https://img.shields.io/github/downloads/ROARPTHEGREAT/portmaster-altocollection/total?style=flat-square&color=1f6feb)](https://github.com/ROARPTHEGREAT/portmaster-altocollection/releases) ![Tested on RG34XXSP](https://img.shields.io/badge/tested_on-RG34XXSP-8957e5?style=flat-square) [![License: MIT](https://img.shields.io/badge/license-MIT-6e7681?style=flat-square)](LICENSE)

<a href="https://store.steampowered.com/app/2837600/"><img src="https://cdn.cloudflare.steamstatic.com/steam/apps/2837600/header.jpg" alt="The Alto Collection banner" width="460"></a>

[**Download**](https://github.com/ROARPTHEGREAT/portmaster-altocollection/releases/latest) &nbsp;·&nbsp; [**Install**](#install) &nbsp;·&nbsp; [**Wiki guide**](https://github.com/ROARPTHEGREAT/ROARPTHEGREAT/wiki/The-Alto-Collection) &nbsp;·&nbsp; [**Report a problem**](https://github.com/ROARPTHEGREAT/portmaster-altocollection/issues) &nbsp;·&nbsp; [**More ports**](#more-ports)

</div>

## Screenshots

<table>
  <tr>
    <td width="50%"><a href="https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2837600/ss_1b103cad1deaacbde4b2f6d11c391573571515e6.1920x1080.jpg"><img src="https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2837600/ss_1b103cad1deaacbde4b2f6d11c391573571515e6.600x338.jpg" alt="The Alto Collection screenshot 1" width="100%"></a></td>
    <td width="50%"><a href="https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2837600/ss_a48635656dc7e04bb4d732ba26e6c94409237878.1920x1080.jpg"><img src="https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2837600/ss_a48635656dc7e04bb4d732ba26e6c94409237878.600x338.jpg" alt="The Alto Collection screenshot 2" width="100%"></a></td>
  </tr>
  <tr>
    <td width="50%"><a href="https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2837600/ss_5d7e10121a9c6426bfa955999ab56f01e23c38d9.1920x1080.jpg"><img src="https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2837600/ss_5d7e10121a9c6426bfa955999ab56f01e23c38d9.600x338.jpg" alt="The Alto Collection screenshot 3" width="100%"></a></td>
    <td width="50%"><a href="https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2837600/ss_f6c45620459dbb1ff22dfe143c3e1c5db2556526.1920x1080.jpg"><img src="https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2837600/ss_f6c45620459dbb1ff22dfe143c3e1c5db2556526.600x338.jpg" alt="The Alto Collection screenshot 4" width="100%"></a></td>
  </tr>
</table>

<sub>Game artwork comes from the game's [official store page](https://store.steampowered.com/app/2837600/) and belongs to its owners.</sub>

## Install

1. Download `altocollection.zip` from [Releases](../../releases/latest) and unzip it on your PC.
2. Copy `The Alto Collection.sh` and the `altocollection` folder into your handheld's ports folder (`Roms/PORTS` on
   Anbernic Stock OS MOD).
3. Copy your Windows game folder into `altocollection/gamedata/`. Keep a copy on your PC: the setup uses it up.
4. Turn on Wi-Fi, put the handheld on its charger and launch **The Alto Collection**. The first launch takes about 15
   to 25 minutes.

Tested on the Anbernic RG34XXSP. Similar 64-bit handhelds should work but have not been confirmed.

## Notes

Thanks to [Team Alto](https://thealtocollection.com/) and [Snowman](https://www.builtbysnowman.com/) for creating The Alto Collection, bringing both Alto's Adventure and Alto's Odyssey together with timeless art, dynamic weather, and unforgettable music.

This port does not include the game: you need the Windows build of The Alto Collection (Unity 2019.2.6f1, Epic Games Store or Steam). Copy its folder or archive into `ports/altocollection/gamedata/`, then start **The Alto Collection** from the Ports menu. The first launch builds the game on the handheld from your copy (about 15 to 25 minutes, once). On the first launch the setup downloads Unity's Android player from Unity's own server (about 15 MB), so Wi-Fi is needed once. It needs a 64-bit (aarch64) handheld.

The game runs natively on Unity's 64-bit Android player via [portmaster-unity](https://github.com/wild1walker/portmaster-unity)'s `ua_host` (`mono-arm64` route). Saves and settings live in `ports/altocollection/data/`; runtime options live in `ports/altocollection/port.env`.

### Hardware Compatibility

Designed for the **Anbernic RG34XXSP** (Allwinner H700, quad Cortex-A53, Mali-G31 MP2 GLES 3.2, 1 GB RAM, 720x480) and similar 64-bit PortMaster handhelds:
- Anbernic RG35XXSP / RG35XXH / RG35XX Plus / RG40XX / RG28XX (H700, 1 GB RAM)
- BattleXP G350 / R36S / Powkiddy RGB30 / X55 (RK3326 / RK3566)
- TrimUI Smart Pro / TrimUI Brick (A133P)
- CFWs: muOS, Knulli, ROCKNIX, ArkOS / dArkOS, AmberELEC (64-bit aarch64)

### Technical Highlights (Verified from Game Assets)

- **Engine**: Unity `2019.2.6f1` MonoBleedingEdge (.NET 4.x) — uses Unity's `unity-2019.2-mbe` Mono runtime for aarch64 Linux (`mono-arm64` route, no on-device IL2CPP compile).
- **Shaders**: Desktop build contains Direct3D 11 shaders only (`m_GraphicsAPIs = [2]`). On first launch, `pmu convert` translates all 90 shaders to OpenGL ES 3.0 via `pmhlslcc` (HLSLcc).
- **Textures (NGUI-Safe Low-RAM Handheld Optimization)**: 1,572 MB of the game's 1,922 MB decoded RGBA32 texture pixels come solely from 187 `1920x1080` `SplashSF*` splash frames (standard Unity `Sprite`s), while menus use NGUI `UIAtlas` textures whose hardcoded pixel coordinates break if scaled. `convert.json` keeps all NGUI atlases and game textures at exact `1.0x` pixel dimensions in ASTC 6x6 (`ASTC 8x8` on <= 1 GB devices) and downscales only `^SplashSF` frames to `0.5x` ASTC 8x8, shrinking total texture size from ~455 MB to ~58 MB with crisp, un-jumbled menus and zero OOM risk.
- **Dual Audio Engines**:
  - *Alto's Adventure* uses Unity `AudioClip` (FSB5) audio — works natively with `pmu convert` PCM budget capping (`8 MB` on 1 GB devices).
  - *Alto's Odyssey* uses **Wwise 2019.1 (`BankVersion 134`)** in `StreamingAssets/Audio/GeneratedSoundBanks/Windows/`. Because upstream `portmaster-unity` currently supports Wwise `BankVersion 128` only, this repository includes [`patches/portmaster-unity-wwise-v134.patch`](patches/portmaster-unity-wwise-v134.patch), which adds verified Wwise `132` / `134` HIRC parsing to `pmu wwise` and `crates/check`. At setup time, `pmu wwise` extracts the Vorbis codebooks from the player's own `AkSoundEngine.dll` and converts all Odyssey soundbanks for `ua_host`'s built-in Wwise player.
- **Offline / DRM**: Epic Online Services (`EOSSDK-Win64-Shipping`) is answered cleanly by `ua_host`'s built-in EOS stub; the game runs fully offline.
- **Gamepad & Console Mode**: Both `PlatformManager` classes run in console/gamepad mode (`UA_PAD_NAME="Xbox Wireless Controller"`). Because the Windows build ships `InControl.dll` compiled with `UNITY_STANDALONE_WIN`, `setup/hooks/post_convert` patches `InControl.Utility::GetPlatformName` to report `"Android"` so InControl selects `XboxOneBluetoothAndroidUnityProfile` (fixing Start/Select pause, D-Pad axes, and L2/R2 triggers). It also auto-activates the first attached controller in `InControl.InputManager::AttachDevice`, notifies new `OnActiveDeviceChanged` subscribers immediately so the Title Selection menu never misses already-active controllers, preserves button focus in `GameSelectionInputManager.<ChangeInputType>`, and guards `ButtonSound` (`OnClick`/`OnHover`/`OnPress`) against `DebugManager.Instance` null-reference exceptions on the Game Selection scene. No analog stick is required for core gameplay (Right Stick is used for Photo Mode panning).
- **Handheld Smoothness & Native High-Resolution Patches (`setup/hooks/post_convert` & `port.env`)**:
  - Runs at **full native panel resolution** (`720x480` on RG34XXSP — Mali-G31 render time is only ~4-12 ms/frame).
  - Disables the first-launch silent `UA_LEARN` run (`UA_LEARN=0`) to avoid `/dev/fb0` flicker against PortMaster's `pm_message` dialog on fbdev handhelds; instead `post_convert` runs `pmu jitwarm-seed` on the player's `Assembly-CSharp.dll` and `port.env` runs `UA_JIT_WARM=1` (`UA_JIT_WARM_DEFER=0`, `UA_JIT_WARM_MS=8`) so all seeded `MonoBehaviour`/`ScriptableObject` methods warm on Launch #1 and any remaining BCL/`Singleton<T>` methods are recorded asynchronously (`ua_jitwrite`) into `data/jitwarm.txt` and pre-compiled ahead on Launch #2+.
  - Disables the per-pixel `FANCY_ON` film-grain noise shader (`SplashScreen.<WarmUpShaders>`) and switches both Odyssey and Adventure `GraphicsManager` to Team Alto's built-in `"Low End"` mobile graphics preset (shared single-pass terrain material, stencil shadows off).
  - Eliminates mid-stage and pause `Resources.UnloadUnusedAssets()` freezes (222-926 ms) in both Odyssey and Adventure `GameStateManager::Update` and `GameStateManager::PauseGame` (scene transitions still unload unused assets cleanly), skips unused end-of-run `SocialManager.<PrepareEndOfRunShare>` `ReadPixels` + `GC.Collect()` stalls in both Adventure and Odyssey (Photo Mode stays intact), and removes stop-the-world `GC.Collect()` stalls in Adventure `ItemPoolManager::Start` and Odyssey `ItemManager.<Start>`.
  - Skips redundant full-scene `FindObjectsOfType` scans on `Action2` (`B`) release during Gameplay and on `Command` (`Start`) release (after Pause/Resume already ran) in both Odyssey and Adventure (`Assembly-CSharp.dll`), eliminating ~74-93 ms button hitches.
  - Rate-limits item/prop spawning to `1` item per frame in both Odyssey `PoolManager::Update` (also disabling the Odyssey tutorial single-frame burst-spawn loop) and Adventure `Alto.Adventure.ItemPoolManager::Update`, preventing stacked unpooled `Object.Instantiate` stalls.
  - Restores clean in-game exit via `Start` or `Select` (`UA_KEYMAP=select:back`) on the Title Screen alongside PortMaster's universal `Select + Start` / `Menu + Start` exit hotkey (`$GPTOKEYB "ua_host"`).
  - Caps `TimeManager.MaxAllowedTimestep` from `0.33333` to `0.05` (max 2 physics steps/frame, keeping Unity's native `FixedTimestep = 0.02` so physics stays in lockstep without refresh-rate beating on 59.57 Hz panels) in `globalgamemanagers` to prevent 500+ ms/frame Box2D catch-up spirals, and disables stack trace unwinding on non-error logs (`stack_trace_types = [1, 1, 0, 0, 1, 1]`).
  - Enables Mono's incremental garbage collector (`UA_MONO64_GC_SLICE=3`, <= 3 ms slices instead of stop-the-world pauses) alongside `UA_THREAD_PRIORITY=1`, `ANDROID_SLES_SAMPLES=1024`, `UA_GL_MEMO=0`, and `UA_ASYNC_UPLOAD=4,transient`.

## Controls

| Button | Action |
|--|--|
| D-Pad | Navigate menus |
| B | Jump / Hold to backflip / Confirm |
| A | Back / Cancel |
| X | Toggle Wingsuit |
| Y | Photo Mode toggle / action |
| L1 / R1 | Switch tabs |
| L2 / R2 | Zoom out / in (Photo Mode) |
| Right Stick | Pan camera (Photo Mode) |
| Start | Pause / Back |
| Select + Start | Quit |

## Building `altocollection.zip`

You only need this to change the port. The [release](../../releases/latest) is ready to install, and `altocollection/` here already holds the built tools.

This repository contains the complete PortMaster port source, Wwise 2019.1 patch, and build automation, with **zero** game files or Unity player files committed. To produce the installable `altocollection.zip` release:

### Step 1: Build the Two Unity `2019.2.6f1` Donor APKs (Once)

Using Unity Hub (free Unity Personal license), install **Unity Editor `2019.2.6f1`** with **Android Build Support** (SDK, NDK, OpenJDK, IL2CPP), then build the two tiny donor APKs using `portmaster-unity`'s `tools/donor/build.sh` (see `portmaster-unity/docs/mono-arm64.md`):

- `donor-2019.2.6f1-il2cpp-arm64.apk`
- `donor-2019.2.6f1-mono-armv7.apk`

Place both APKs in a local folder (e.g. `./donors/`).

### Step 2: Build the ARM64 Runtime/Toolchain & Package the Zip

**Option A: Local Linux / macOS / WSL2 (with Docker and git)**

```sh
DONORS=/path/to/donors ./build-release.sh
```

This script automatically clones `wild1walker/portmaster-unity` (with submodules), applies `patches/portmaster-unity-wwise-v134.patch`, builds `ua_host`, `pmu` (with Wwise v134 support), `pmhlslcc`, the Mono64 bridge (`libil2cpp_mono.so`), and Unity's `unity-2019.2-mbe` aarch64 Mono runtime, runs `cargo test -p wwise`, and packages `out/altocollection.zip`.

**Option B: GitHub Actions (No Local Docker/WSL Needed)**

Push this repository to GitHub and trigger the **Build PortMaster Release** workflow (`.github/workflows/build-port.yml`) from the Actions tab. It compiles all ARM64 binaries and runs the Wwise v134 test suite automatically on GitHub's Linux runners, uploading the ready-to-package toolchain bundle (or the complete `altocollection.zip` if donor APK URLs/artifacts are provided).

### Manual `portmaster-unity` Commands

```sh
git clone --recurse-submodules https://github.com/wild1walker/portmaster-unity.git
cd portmaster-unity
git apply /path/to/portmaster-altocollection/patches/portmaster-unity-wwise-v134.patch
docker build -t ua-rust -f setup-rs/docker/Dockerfile.gcc10 setup-rs/docker
# On x86_64 hosts, also build the fast cross-compiler image:
docker build -t ua-rust-cross -f setup-rs/docker/Dockerfile.cross setup-rs/docker
runtime/build.sh                                            # ua_host (arm64)
setup-rs/tools/build_pmu.sh tools/port/out/pmu              # pmu (aarch64 static, with Wwise v134)
ARCH=arm64 tools/hlslcc/build.sh                            # pmhlslcc (aarch64 HLSLcc)
runtime/mono64/build.sh                                     # libil2cpp_mono.so (aarch64 Mono bridge)
tools/mono64/build-mono.sh 2019.2.6f1 tools/mono64/work     # Unity 2019.2 Mono runtime (aarch64)
setup-rs/tools/pmu.sh port new altocollection --out /path/to/portmaster-altocollection
DONORS=/path/to/donors setup-rs/tools/pmu.sh port package /path/to/portmaster-altocollection --out /path/to/portmaster-altocollection/out
```

### Installing on Your Handheld

1. Copy `out/altocollection.zip` into PortMaster's `autoinstall/` folder and open PortMaster (or extract `The Alto Collection.sh` and `altocollection/` directly into your `ports/` directory).
2. Copy your `The Alto Collection` Windows folder (containing `The Alto Collection_Data/`) into `ports/altocollection/gamedata/`.
3. Launch **The Alto Collection** from your handheld's Ports menu and wait for the one-time setup to finish.

> **Before submitting to PortMaster-New**: Replace `porter = ["Community Port"]` in `port.toml` with your Discord handle, and capture a real 4:3 screenshot (`>= 640x480`, `screenshot.png`) and cover art (`cover.png`) on hardware.

## Main contributor

<table>
  <tr>
    <td align="center"><a href="https://github.com/ROARPTHEGREAT"><img src="https://github.com/ROARPTHEGREAT.png?size=160" alt="ROARPTHEGREAT" width="80" height="80"><br><b>ROARPTHEGREAT</b></a><br><sub>Port creator and maintainer</sub></td>
  </tr>
</table>

Want to help? Read the [contributing guide](https://github.com/ROARPTHEGREAT/.github/blob/main/CONTRIBUTING.md).

## More ports

<table>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/altos-adventure-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/6c/59/e8/6c59e8a7-4f22-b9be-1845-90068e9d3416/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Alto's Adventure</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/altos-odyssey-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/c7/ab/8b/c7ab8bfc-54af-0115-f322-fcc09edeb2b0/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Alto's Odyssey</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/darkside-detective-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/a3/20/28/a3202848-ec1c-7442-0029-b85c649d07b4/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>The Darkside Detective</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/darkside-detective-2-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/b8/10/a9/b810a9d2-15d1-09cf-684d-09a332c7f67d/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>The Darkside Detective 2</b></sub></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/gtasa-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/c0/02/f2/c002f295-cf73-0278-8e73-d8d1f9e7a9af/AppIcon-0-0-1x_U007emarketing-0-7-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Grand Theft Auto: San Andreas</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/happywheels-portmaster"><img src="https://play-lh.googleusercontent.com/1kcsMeVcPtBj6bV3wQWuLBcpfdWekxjMt3eXo5dRXr9NfEt2i5lIe-mKSLrPwyfTt40Fctysl-jZnZdsiB9CkQ=s256" alt="" height="56"><br><sub><b>Happy Wheels</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/lasthorizon-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple69/v4/55/6c/6c/556c6c7f-bb08-b9d9-2821-0781a730be15/mzl.gkcplfbf.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Last Horizon</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/portmaster-mutazione"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/ab/cc/d3/abccd300-0a6c-426f-15d7-b6bf43b70bce/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Mutazione</b></sub></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/pikuniku-portmaster"><img src="https://cdn.cloudflare.steamstatic.com/steam/apps/572890/header.jpg" alt="" height="56"><br><sub><b>Pikuniku</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/spacegrunts-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/a9/35/21/a9352153-73f2-292c-7a5e-002e3a1881d2/AppIcon-1x_U007emarketing-0-11-0-85-220-0.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Space Grunts</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/spacegrunts2-portmaster"><img src="https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/30/c8/c8/30c8c883-0025-c6aa-c382-020ff0be6798/AppIcon-1x_U007emarketing-0-11-0-85-220-0.png/256x256bb.jpg" alt="" height="56"><br><sub><b>Space Grunts 2</b></sub></a></td>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/abyssal-portmaster"><img src="https://raw.githubusercontent.com/TheWWWorm/abyssal/61e700fce5bac36065c9a1143732c5bff08a2a74/game/ui/abyssal-icon.png" alt="" height="56"><br><sub><b>Abyssal</b></sub></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/ROARPTHEGREAT/galaxyonfire-portmaster"><img src="https://raw.githubusercontent.com/TheWWWorm/galaxian/61cabf492fb54c1655cbba8ab10a94c80fc6fc0b/docs/branding/icon.png" alt="" height="56"><br><sub><b>Galaxy on Fire</b></sub></a></td>
  </tr>
</table>

<div align="center">

### Follow me

[![Facebook](https://img.shields.io/badge/Facebook-1877F2?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/rafiqurrahmanpriyam) [![Instagram](https://img.shields.io/badge/Instagram-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/rafiqurrahmanpriyam) [![Reddit profile](https://img.shields.io/badge/Reddit-FF4500?style=for-the-badge&logo=reddit&logoColor=white)](https://www.reddit.com/user/Dull-Gate-9567/) [![r/RG34XXSP community](https://img.shields.io/badge/r%2FRG34XXSP-FF4500?style=for-the-badge&logo=reddit&logoColor=white)](https://www.reddit.com/r/RG34XXSP/)

If this port works for you, a star helps other players find it.

</div>
