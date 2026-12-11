# Homebrew cask for Alloy. Rendered by scripts/bump-cask.sh into
# centopw/homebrew-tap/Casks/alloy-client.rb; the release workflow does this after every stable release.
# Change this template and the script, never the copy in the tap by hand.
cask "alloy-client" do
  version "0.6.0"
  sha256 arm:   "48f8ff2d2f81939e625396749b2d9cfe4225cecce56332a02e6bc4c68a3b98ba",
         intel: "768494f904980710fdc5da24942b91d96f7b8086bd81ef1d576fbea440f6c7b4"

  on_arm do
    url "https://github.com/centopw/alloy/releases/download/v#{version}/Alloy_#{version}_aarch64.dmg"
  end
  on_intel do
    url "https://github.com/centopw/alloy/releases/download/v#{version}/Alloy_#{version}_x64.dmg"
  end

  name "Alloy"
  desc "Client for personal Telegram and Facebook Messenger accounts"
  homepage "https://github.com/centopw/alloy"

  # The cask is bumped by the release workflow; the app then installs its own updates (Tauri updater).
  livecheck do
    skip "Updated by scripts/bump-cask.sh in the release workflow"
  end

  auto_updates true
  depends_on :macos

  app "Alloy.app"

  zap trash: [
    "~/Library/Application Support/vn.hce.alloy",
    "~/Library/Caches/vn.hce.alloy",
    "~/Library/Logs/vn.hce.alloy",
    "~/Library/Preferences/vn.hce.alloy.plist",
    "~/Library/Saved Application State/vn.hce.alloy.savedState",
    "~/Library/WebKit/vn.hce.alloy",
  ]

  caveats <<~EOS
    Alloy is signed with a stable self-signed certificate but is not notarized, so the first launch
    needs one extra step: right-click Alloy in Applications and choose Open, or allow it under
    System Settings > Privacy & Security > Open Anyway.

    Homebrew only loads casks from trusted taps: if it refuses this one, run
      brew trust --cask centopw/tap/alloy-client
  EOS
end
