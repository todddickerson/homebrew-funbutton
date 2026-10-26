cask "funbutton" do
  version "0.1.8"
  sha256 "c186f57dec651c9a43dd104a287985bf6a8dae9beed1b9794ae940fc24b1285a"

  url "https://github.com/todddickerson/funbutton/releases/download/v#{version}/FunButton_#{version}_aarch64.dmg"
  name "FunButton"
  desc "On-device push-to-talk dictation that types clean text at your cursor"
  homepage "https://funbutton.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "FunButton.app"

  # The alpha ships ad-hoc signed — the Developer ID certificate is still pending.
  # macOS mislabels a *quarantined* ad-hoc app as "damaged and can't be opened,"
  # and Homebrew applies com.apple.quarantine to casks by default. Clear it from
  # OUR OWN bundle (and nothing else) so the app opens with no scary dialog and
  # without the user ever running `xattr -cr`. This does NOT weaken Gatekeeper
  # globally — every other app on the machine stays protected. Remove this
  # postflight once notarized builds ship (see SIGNING.md).
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/FunButton.app"],
        writable_paths: ["{{appdir}}/FunButton.app"]
  end

  uninstall quit: "ai.funbutton.desktop"

  zap trash: [
    "~/Library/Application Support/ai.funbutton.desktop",
    "~/Library/Caches/ai.funbutton.desktop",
    "~/Library/HTTPStorages/ai.funbutton.desktop",
    "~/Library/Preferences/ai.funbutton.desktop.plist",
    "~/Library/Saved Application State/ai.funbutton.desktop.savedState",
    "~/Library/WebKit/ai.funbutton.desktop",
  ]

  caveats <<~EOS
    FunButton runs entirely on-device. On first launch, grant it:
      Microphone        so it can hear you
      Accessibility     so it can type text at your cursor
      Input Monitoring  so it can detect your push-to-talk key

    Then open Settings from the menu-bar icon to pick your hotkey. The on-device
    models (~1.1 GB) download once on first run, then it works fully offline.
  EOS
end
