# FunButton Homebrew tap

Install [FunButton](https://funbutton.ai) — on-device push-to-talk dictation for macOS — with one command:

```sh
brew install --cask todddickerson/funbutton/funbutton
```

No "damaged" dialog. No `xattr -cr`. No Apple account. Homebrew fetches the latest
release, drops `FunButton.app` into `/Applications`, and clears the quarantine
flag that macOS uses to mislabel the (currently unsigned) alpha as *"damaged and
can't be opened."*

## Requirements

- Apple Silicon (arm64) Mac
- macOS 12 Monterey or newer

## Update / uninstall

```sh
brew upgrade --cask funbutton           # update to the latest release
brew uninstall --cask funbutton         # remove the app (keeps your models + settings)
brew uninstall --zap --cask funbutton   # also remove on-device models, settings, caches
```

## Why does the cask clear quarantine?

FunButton's alpha ships ad-hoc signed — the Developer ID certificate is still
pending. macOS mislabels a *quarantined* ad-hoc app as "damaged and can't be
opened." The cask's `postflight` clears `com.apple.quarantine` from the FunButton
bundle **and nothing else** — Gatekeeper stays on for every other app on your Mac.
Once notarized builds ship, this step goes away.

See [SIGNING.md](https://github.com/todddickerson/funbutton/blob/main/SIGNING.md)
for the full story and the permanent fix.

## Source

FunButton is GPLv3 and built in public:
<https://github.com/todddickerson/funbutton>
