# Homebrew tap for yubiUI

This tap provides the notarized Apple Silicon macOS package for [yubiUI](https://github.com/DKarakis/yubiUI-desktop).

## Install

```bash
brew tap DKarakis/yubiui
brew trust --cask DKarakis/yubiui/yubiui
brew install --cask yubiui
```

Homebrew 7 and later requires explicit trust for third-party casks. This command trusts only the yubiUI cask, not the entire tap.

Or install directly:

```bash
brew trust --cask DKarakis/yubiui/yubiui
brew install --cask DKarakis/yubiui/yubiui
```

Requirements:

- macOS 13 or later on Apple Silicon
- A supported YubiKey

The cask downloads the Developer ID signed, Apple-notarized, and stapled DMG from the project's GitHub Release. It does not change TCC permissions, LaunchAgents, preferences, or recovery records. Application settings are preserved on uninstall.

For macOS USB HID access, the system may request **Input Monitoring** permission for OTP/FIDO features. Smart-card features such as Authenticator and PIV remain available without it.

## Maintain

For each release, update `Casks/yubiui.rb` with the new version and the DMG's SHA-256, then run:

```bash
brew tap DKarakis/yubiui
brew trust --cask DKarakis/yubiui/yubiui
brew audit --cask --strict --online DKarakis/yubiui/yubiui
brew fetch --cask DKarakis/yubiui/yubiui
brew install --cask --dry-run DKarakis/yubiui/yubiui
```

While `v0.1.0` is marked as a GitHub prerelease, append `--except=github_prerelease_version` to the online audit. Remove this exception for a stable release.

See the [main yubiUI repository](https://github.com/DKarakis/yubiUI-desktop) for application development, issues, and release notes.
