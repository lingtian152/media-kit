# [package:media_kit_libs_android_video](https://github.com/media-kit/media-kit)

[![](https://img.shields.io/discord/1079685977523617792?color=33cd57&label=Discord&logo=discord&logoColor=discord)](https://discord.gg/h7qf2R9n57) [![Github Actions](https://github.com/media-kit/media-kit/actions/workflows/ci.yml/badge.svg)](https://github.com/media-kit/media-kit/actions/workflows/ci.yml)

Android package providing video (& audio) native libraries for [`package:media_kit`](https://github.com/media-kit/media-kit).

## License

Copyright © 2021 & onwards, Hitesh Kumar Saini <<saini123hitesh@gmail.com>>

This project & the work under this repository is governed by MIT license that can be found in the [LICENSE](./LICENSE) file.

## Using locally built PiliPlus Rust EQ libmpv

The Android EQ API requires custom libmpv binaries containing the `pili_eq`
filter. The current Android APK build produces three supported artifacts
(`arm64-v8a`, `armeabi-v7a`, and `x86_64`) from
[lingtian152/libmpv-android-video-build](https://github.com/lingtian152/libmpv-android-video-build).
Download the JAR artifact from the successful
[Actions run #5](https://github.com/lingtian152/libmpv-android-video-build/actions/runs/48924678175)
and extract the three JAR files into `android/.build/pili-eq-libs` in the
PiliPlus checkout.

Add this property to the PiliPlus `android/gradle.properties`:

```properties
piliEqAndroidJarsDir=.build/pili-eq-libs
```

The path is resolved relative to the Android root project. The Gradle task
checks that all three JARs exist and verifies their SHA-256 checksums before
packaging. When the property is absent, this package keeps its existing
native-branch artifact downloads. Those upstream artifacts do not contain the
custom `pili_eq` filter and must not be used to claim Android Rust EQ is active.

The custom Rust DSP component is GPL-3.0-only. Distributing custom libmpv JARs
requires complying with that license and providing the corresponding source;
this override is intended for the GPL-licensed PiliPlus build.
