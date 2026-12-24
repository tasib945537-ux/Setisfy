# Android APK export

The project is Android-oriented, but an APK is **not yet built**.

To export locally:
1. Install Godot 4.4.1 or newer.
2. Install the Android SDK and JDK version supported by that Godot release.
3. In Godot, open **Editor → Manage Export Templates** and install matching export templates.
4. Open **Project → Export**, add an Android preset, and configure the package name and app label.
5. Configure the Android SDK paths in **Editor Settings → Export → Android**.
6. Export a debug APK first and test it on a physical device before preparing a release build.

Do not commit signing passwords or private keystores to GitHub. A release APK needs a securely managed signing key. The first prototype still needs real-device input/layout testing and performance profiling before it can be called device-ready.
