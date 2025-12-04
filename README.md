# cool-retro-term (Retro Frame Edition)

> **Fork of [cool-retro-term](https://github.com/Swordfish90/cool-retro-term) by [Filippo Scognamiglio (Swordfish90)](https://github.com/Swordfish90)**

|> Default Amber|C:\ IBM DOS|$ Default Green|
|---|---|---|
|![Default Amber Cool Retro Term](https://user-images.githubusercontent.com/121322/32070717-16708784-ba42-11e7-8572-a8fcc10d7f7d.gif)|![IBM DOS](https://user-images.githubusercontent.com/121322/32070716-16567e5c-ba42-11e7-9e64-ba96dfe9b64d.gif)|![Default Green Cool Retro Term](https://user-images.githubusercontent.com/121322/32070715-163a1c94-ba42-11e7-80bb-41fbf10fc634.gif)|

## Description

cool-retro-term is a terminal emulator which mimics the look and feel of the old cathode tube screens.
It has been designed to be eye-candy, customizable, and reasonably lightweight.

It uses the QML port of qtermwidget (Konsole): https://github.com/Swordfish90/qmltermwidget.

This terminal emulator works under Linux and macOS and requires Qt5. It's suggested that you stick to the latest LTS version.

Settings such as colors, fonts, and effects can be accessed via context menu.

## Modifications in this Fork

This fork restores and enhances the **retro frame feature** from version v1.0.0, which was removed in later versions. The modifications include:

### New Features

- **Textured Retro Frames**: Restored the classic retro monitor frames with PNG textures and normal maps for realistic lighting effects
  - **Simple White Frame**: Clean white CRT monitor frame
  - **Rough Black Frame**: Vintage black rough-textured frame

- **Frame Selection UI**: Added a "Frame style" dropdown in Settings > General > Screen to choose between:
  - No frame
  - Simple white frame
  - Rough black frame

### Bug Fixes

- **Removed inverted text reflections**: Fixed an issue where text was being mirrored/reflected incorrectly on the screen edges when screen curvature was enabled

### Technical Changes

- Added `frames/` directory with frame QML components and textures
- Modified `ApplicationSettings.qml` to support frame selection and persistence
- Modified `ShaderTerminal.qml` to disable the simple frame when textured frames are active
- Modified `main.qml` to render frames as an overlay layer
- Updated `resources.qrc` to include new frame assets

## Screenshots
![Image](<https://i.imgur.com/TNumkDn.png>)
![Image](<https://i.imgur.com/hfjWOM4.png>)
![Image](<https://i.imgur.com/GYRDPzJ.jpg>)

## Install

Download the AppImage from the Releases page.

## Building

Check out the wiki and follow the instructions on how to build it on [Linux](https://github.com/Swordfish90/cool-retro-term/wiki/Build-Instructions-(Linux)) and [macOS](https://github.com/Swordfish90/cool-retro-term/wiki/Build-Instructions-(macOS)).

## Credits

- **Original Author**: [Filippo Scognamiglio (Swordfish90)](https://github.com/Swordfish90)
- **Original Repository**: https://github.com/Swordfish90/cool-retro-term
- **License**: GPL-3.0 (same as original)

## License

This project is licensed under the GNU General Public License v3.0 - see the original [LICENSE](LICENSE) file for details.
