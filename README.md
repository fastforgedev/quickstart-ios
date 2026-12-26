# Quickstart iOS

[![Release](https://github.com/fastforgedev/quickstart-ios/actions/workflows/release.yml/badge.svg)](https://github.com/fastforgedev/quickstart-ios/actions/workflows/release.yml)

Minimal native [iOS](https://developer.apple.com/ios/) (SwiftUI + Xcode) quickstart template preconfigured for building, packaging, and publishing with [Fastforge](https://fastforge.dev).

## What's Included

- Native iOS SwiftUI app (`QuickstartIOS.xcodeproj`, generated from `project.yml`)
- [`ExportOptions.plist`](ExportOptions.plist) template for `app-store-connect` IPA export
- [`.fastforge/config.yaml`](.fastforge/config.yaml) project metadata & icon (`assets/icon.png`)
- [`.github/workflows/release.yml`](.github/workflows/release.yml) GitHub Actions workflow using `fastforgedev/actions/setup@main` and showing the `fastforgedev/actions/package@main` + `fastforgedev/actions/publish@main` setup

## Local Usage

Configure your Apple Development Team in Xcode (or pass `--build-setting DEVELOPMENT_TEAM=<TEAM_ID>`) and run:

```sh
fastforge package \
  --platform ios \
  --targets ipa \
  --flutter-build-args project=QuickstartIOS.xcodeproj,scheme=QuickstartIOS,configuration=Release,export-options-plist=ExportOptions.plist
```

## CI/CD with GitHub Actions

- Out of the box, CI runs an unsigned iOS release build check (`CODE_SIGNING_ALLOWED=NO`) on `macos-latest` so template forks stay green without Apple certificates.
- Uncomment the signing + `fastforgedev/actions/package@main` + `fastforgedev/actions/publish@main` steps in [`.github/workflows/release.yml`](.github/workflows/release.yml) once you add your Apple signing and App Store Connect secrets.

## Documentation

- [Fastforge Xcode Builder Guide](https://github.com/fastforgedev/fastforge/blob/main/docs/en/builders/xcode.md)
- [Fastforge GitHub Actions](https://github.com/fastforgedev/actions)

## License

[MIT](LICENSE)
