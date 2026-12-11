# [package:media_kit_libs_android_video](https://github.com/media-kit/media-kit)

[![](https://img.shields.io/discord/1079685977523617792?color=33cd57&label=Discord&logo=discord&logoColor=discord)](https://discord.gg/h7qf2R9n57) [![Github Actions](https://github.com/media-kit/media-kit/actions/workflows/ci.yml/badge.svg)](https://github.com/media-kit/media-kit/actions/workflows/ci.yml)

Android package providing video (& audio) native libraries for [`package:media_kit`](https://github.com/media-kit/media-kit).

## Using a locally built PiliPlus Rust EQ libmpv

The Android EQ control API requires a custom libmpv binary containing the
`pili_eq` filter. Build the four Android artifacts from
[lingtian152/libmpv-android-video-build](https://github.com/lingtian152/libmpv-android-video-build)
and download the workflow's JAR artifacts.

For a local Flutter app build, add the following property to
`android/gradle.properties` (use the absolute path to the directory containing
the four JAR files):

```properties
piliEqAndroidJarsDir=/absolute/path/to/output
```

Gradle then uses those local artifacts instead of downloading the upstream
libmpv v1.1.5 binaries. When the property is absent, the package retains its
upstream default behavior.

Do not enable the Android EQ API against the upstream binaries: they do not
contain the custom `pili_eq` filter.

The custom Rust DSP component is licensed under GPL-3.0-only. Distributing
custom libmpv JARs therefore requires complying with that license and providing
the corresponding source; this override is intended for the GPL-licensed
PiliPlus build.

## License

Copyright © 2021 & onwards, Hitesh Kumar Saini <<saini123hitesh@gmail.com>>

This project & the work under this repository is governed by MIT license that
can be found in the [LICENSE](./LICENSE) file.
