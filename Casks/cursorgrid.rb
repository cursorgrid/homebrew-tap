cask "cursorgrid" do
  version "0.1.3"
  sha256 "0020e40b06c99ce7860abd8d672b20a6f418b367ed63e35ec3d5c13b70602acc"

  url "https://github.com/cursorgrid/homebrew-tap/releases/download/v#{version}/CursorGrid.dmg"
  name "CursorGrid"
  desc "Move and click the pointer from the keyboard with a grid"
  homepage "https://cursorgrid.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CursorGrid.app"

  uninstall quit: "com.cursorgrid.app"

  # The app keeps no files of its own yet; only macOS may write these.
  zap trash: [
    "~/Library/Preferences/com.cursorgrid.app.plist",
    "~/Library/Saved Application State/com.cursorgrid.app.savedState",
  ]
end
