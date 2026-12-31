# Rendered from packaging/homebrew/gokeys.rb.in in centopw/gokeys by its Homebrew workflow.
# Change that template, never the copy in the tap.
cask "gokeys" do
  version "0.3.1"
  sha256 "c79549ae00c31910d7165b7e638ba57ff849162ba0fee6b3df1071dcd192067b"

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
