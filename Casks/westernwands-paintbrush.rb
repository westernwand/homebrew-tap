cask "westernwands-paintbrush" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/westernwand/paintbrush/releases/download/v#{version}/westernwands-paintbrush-#{version}.zip"
  name "westernwand's Paintbrush"
  desc "Paint app with layers and transparency"
  homepage "https://github.com/westernwand/paintbrush"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "westernwand's Paintbrush.app"

  zap trash: [
    "~/Library/Preferences/io.github.westernwand.paintbrush.plist",
    "~/Library/Saved Application State/io.github.westernwand.paintbrush.savedState",
  ]

  caveats <<~EOS
    westernwand's Paintbrush isn't notarized by Apple, so macOS blocks it the first time.
    To allow it:
      1. Try to open the app once.
      2. Go to System Settings > Privacy & Security, scroll down, and choose Open Anyway.
  EOS
end
