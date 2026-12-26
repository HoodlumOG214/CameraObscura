# CameraObscura

Rebuilt from the ground up from PotatoRecomp since his wasnt open source, this is an unofficial native Android port of **Fatal Frame** (Xbox, 2002) and **Fatal Frame II: Crimson Butterfly Director's Cut** (Xbox, 2004). Both games are statically recompiled from their original Xbox code, so they run natively instead of through an emulator. Both games are in one app with a shared launcher.

| ![CameraObscura](/images/Screenshot_20261225-012256_CameraObscura.png) |

| ![Button layout](/images/Screenshot_20261225-012305_CameraObscura.png) |

| ![CameraObscura](/images/Screenshot_20261225_154200_CameraObscura.jpg) |

> [!IMPORTANT]
> No game files are included. You need your own legally acquired copy of each game.



## Download

Get the latest APK from [Releases](https://github.com/HoodlumOG214/CameraObscura/releases/latest).

When the launcher opens and the device is online, it checks for a newer version. If one is out, it shows a notice with a download link. Updating is always optional.

## Requirements

- An ARM64 Android device running Android 10 or newer.
- A GPU with Vulkan 1.1. Adreno, Mali, PowerVR and Xclipse GPUs are supported.
- The game files from these versions:

| Game | Region |
| --- | --- |
| Fatal Frame | NTSC-U |
| Fatal Frame II: Crimson Butterfly Director's Cut | NTSC-U |

## Installation

1. Install the APK.
2. Open the app and allow All Files Access.
3. Copy either the game's `.iso` or its extracted files (`default.xbe` plus its data folders) into these folders:
   ```
   /storage/emulated/0/FF-Collection/FatalFrame/
   /storage/emulated/0/FF-Collection/FatalFrame2/
   ```
4. Pick a game in the launcher and tap **Play**.

## Features

- **Frame rate**:
  - Fatal Frame runs at its native 60 FPS.
  - Fatal Frame II runs at 30 FPS, with optional 60 FPS frame interpolation.
- **Camera modes**:
  - The original fixed cameras.
  - An over-the-shoulder third-person camera.
  - A first-person mode (Fatal Frame II only! currently inverted, working on fix).
- **Graphics**:
  - Resolution scale.
  - FXAA or SSAA.
  - Anisotropic filtering.
  - A sharpening upscaler.
  - 4:3, 16:9 or full-screen aspect ratio.
  - Frameskip and an FPS counter.
- **Touch controls**:
  - A layout editor, and adjustable opacity.
  - Two button styles:
    - **Retropad**: Xbox-style button letters.
    - **Icons**: shows each button's action, and switches to the Camera Obscura actions while the Finder is up.
- **Controllers**:
  - Bluetooth and USB gamepads, with rumble.
  - Touch controls hide automatically when a controller connects.
- **Gyro aim** with the Camera Obscura.
- **Saves**: savedata export and import.

## Reporting issues

Open an [issue](https://github.com/HoodlumOG214/CameraObscura/issues) and include:

- Your phone model and GPU.
- The game.
- What happened.
- If possible, the logs from the app's folder.

## Disclaimer

This is a fan project. It is not affiliated with or endorsed by Koei Tecmo or Microsoft. Fatal Frame and Fatal Frame II are trademarks of Koei Tecmo. Do not ask for game files.
