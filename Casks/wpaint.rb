cask "wpaint" do
  version "0.1.1"
  sha256 "c26814e3f08e36d01d809dd0b980f2b5ef7956433c55b92a60d0d17c7f530ca8"

  url "https://github.com/westernwand/wpaint/releases/download/v#{version}/wpaint-#{version}.zip"
  name "wpaint"
  desc "Paint app with layers, a spiritual successor to Paintbrush"
  homepage "https://github.com/westernwand/wpaint"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "wpaint.app"

  zap trash: [
    "~/Library/Preferences/io.github.westernwand.paintbrush.plist",
    "~/Library/Preferences/io.github.westernwand.wpaint.plist",
    "~/Library/Saved Application State/io.github.westernwand.paintbrush.savedState",
    "~/Library/Saved Application State/io.github.westernwand.wpaint.savedState",
  ]

  caveats <<~EOS
    wpaint isn't notarized by Apple, so macOS blocks it the first time.
    To allow it:
      1. Try to open the app once.
      2. Go to System Settings > Privacy & Security, scroll down, and choose Open Anyway.
  EOS
end
