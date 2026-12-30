cask "wpaint" do
  version "0.2.0"
  sha256 "73f04b9ab7e3c4a33529296f35a0556de1e6d8deb932b2901f417183bdfc3a23"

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
