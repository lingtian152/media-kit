# [package:media_kit_libs_android_video](https://github.com/media-kit/media-kit)

[![](https://img.shields.io/discord/1079685977523617792?color=33cd57&label=Discord&logo=discord&logoColor=discord)](https://discord.gg/h7qf2R9n57) [![Github Actions](https://github.com/media-kit/media-kit/actions/workflows/ci.yml/badge.svg)](https://github.com/media-kit/media-kit/actions/workflows/ci.yml)

Android package providing video (& audio) native libraries for [`package:media_kit`](https://github.com/media-kit/media-kit).

## License

Copyright © 2021 & onwards, Hitesh Kumar Saini <<saini123hitesh@gmail.com>>

This project & the work under this repository is governed by MIT license that can be found in the [LICENSE](./LICENSE) file.

## Using a locally built PiliPlus Rust EQ libmpv

The Android EQ control API requires a custom libmpv binary that contains the
`pili_eq` filter. Build the four Android artifacts from
[lingtian152/libmpv-android-video-build](https://github.com/lingtian152/libmpv-android-video-build),
download its `output` artifacts, and pass the directory containing the four
JAR files to Gradle:

```sh
flutter build apk --release \
  --dart-define=unused=unused
```

For Gradle-based builds, set the project property
`piliEqAndroidJarsDir` to that directory (for example with
`-PpiliEqAndroidJarsDir=/path/to/output`). When the property is absent, this
package keeps using the upstream libmpv v1.1.5 artifacts.

Do not enable the Android EQ API against the upstream binaries: they do not
contain the custom `pili_eq` filter.
