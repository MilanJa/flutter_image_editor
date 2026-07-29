## 1.2.1

 - **FEAT**: migrate the Android build to Built-in Kotlin, dropping the Kotlin Gradle Plugin
   (KGP). AGP 9 removes support for applying KGP explicitly and Flutter warns that plugins
   doing so will fail to build. `jvmTarget` moved to the `kotlin.compilerOptions` DSL.
   Requires Flutter >= 3.44.0.

## 1.2.0

 - **FIX**: error for new sdk.
 - **FEAT**: upgrade android sdk to 35.

## 1.1.2

 - **FIX**: add android.compileOptions.compatibility, upgrade kotlin version.

# CHANGELOG

## 1.1.1

- Upgrade `image_editor_platform_interface` to `1.1.0`.

## 1.1.0

Feat:

- Support `TextAlign` for `EditorText`.
- Added AGP 8 Support by @jgrubesa-most in [#117](https://github.com/fluttercandies/flutter_image_editor/pull/117)

## 1.0.1

Fix:

- macOS
  - The problem of `DrawOption`.

## 1.0.0

- Initial release.
The version code was copied from 1.2.0 of the [image_editor][] plugin.

[image_editor]: https://pub.dev/packages/image_editor
