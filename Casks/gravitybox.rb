# frozen_string_literal: true

cask "gravitybox" do
  version "1.3.1"
  sha256 "75558eeab346fa1dd2462acafe84aed004781a26b5878941e19da2cb69f13988"

  url "https://github.com/Enzoo404/gravitybox/releases/download/v#{version}/GravityBox-#{version}-arm64.dmg"
  name "GravityBox"
  desc "Lightweight, non-invasive companion toolbox for Google Antigravity"
  homepage "https://github.com/Enzoo404/gravitybox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "GravityBox.app"

  uninstall launchctl: "local.gravitybox.lifecycle",
            quit:      "local.gravitybox.app"

  zap trash: [
    "~/Library/Application Support/GravityBox",
    "~/Library/Caches/GravityBox",
    "~/Library/LaunchAgents/local.gravitybox.lifecycle.plist",
    "~/Library/Preferences/local.gravitybox.app.plist",
    "~/Library/Saved Application State/local.gravitybox.app.savedState",
  ]

  caveats <<~EOS
    GravityBox is open-source and currently ad-hoc signed (not Apple-notarized).
    If macOS blocks the first launch, clear quarantine once:
      xattr -cr /Applications/GravityBox.app

    Intel (x86_64) Macs are not covered by prebuilt releases; build from source instead.
  EOS
end
