cask "tictap" do
  version "0.1.0"
  sha256 "512d049c862d9481a59400a1e3676e55102f27eea55620d1f45ce3b7e79e2a13"

  url "https://github.com/bitvibelabs/TicTap/releases/download/v#{version}/TicTap-v#{version}.zip"
  name "TicTap"
  desc "Scroll-wheel haptics and click sounds for the trackpad"
  homepage "https://github.com/bitvibelabs/TicTap"

  depends_on macos: ">= :sonoma"

  app "TicTap.app"

  caveats <<~EOS
    TicTap is not notarized. On first launch, right-click TicTap.app and
    choose Open, then confirm. It needs a Force Touch trackpad for haptics
    and will ask for Accessibility permission to see scroll events.
  EOS

  zap trash: [
    "~/Library/Preferences/com.bitvibelabs.tictap.plist",
  ]
end
