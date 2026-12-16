cask "fannic" do
  version "1.0.1"
  sha256 "5e5b839ceefd3ba12bbc8c23db800099037c597f6515f45b5e69c0e5df9324a8"

  url "https://github.com/HanryYu/Fannic/releases/download/v#{version}/Fannic-#{version}-arm64.dmg"
  name "Fannic"
  desc "Native macOS fan control utility with custom temperature curves"
  homepage "https://github.com/HanryYu/Fannic"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Fannic.app"

  uninstall quit: "io.fanline.app"

  zap trash: [
    "~/Library/Application Support/Fanline",
    "~/Library/Caches/io.fanline.app",
    "~/Library/Preferences/io.fanline.app.plist",
    "~/Library/Saved Application State/io.fanline.app.savedState",
  ]
end
