# Rendered from packaging/homebrew/gokeys.rb.in in centopw/gokeys by its Homebrew workflow.
# Change that template, never the copy in the tap.
cask "gokeys" do
  version "0.3.3"
  sha256 "c95a0ccf79f362cb2d01dbb4d1a882708ee444a604ef4b5fd0e77c6cd2ba0102"

  url "https://github.com/centopw/gokeys/releases/download/v#{version}/goKeys.dmg"
  name "goKeys"
  desc "Vietnamese input method"
  homepage "https://github.com/centopw/gokeys"

  livecheck do
    skip "Updated by the Homebrew workflow after each release"
  end

  depends_on macos: :monterey

  app "goKeys.app"

  uninstall launchctl: "com.centopw.gokeys.daemon",
            quit:      "com.centopw.gokeys"

  zap trash: [
    "~/Library/Application Support/gokeys",
    "~/Library/Caches/com.centopw.gokeys",
    "~/Library/Caches/gokeys-settings",
    "~/Library/LaunchAgents/com.centopw.gokeys.daemon.plist",
    "~/Library/WebKit/com.centopw.gokeys",
    "~/Library/WebKit/gokeys-settings",
  ]

  caveats <<~EOS
    Cài hoặc cập nhật xong nhớ mở goKeys lên thì mới gõ được.

    Nếu macOS không cho mở: vào Cài đặt hệ thống > Quyền riêng tư & Bảo mật,
    kéo xuống cuối rồi bấm Vẫn mở.

    Open goKeys after every install or upgrade. If macOS blocks it, go to
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
