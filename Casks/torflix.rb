cask "torflix" do
  arch arm: "arm64", intel: "x64"

  version "0.35.0"
  sha256 arm:   "aea67296ea6a85164bd6690ced23e8d6159253037e879b59dbb00a221390245c",
         intel: "8f80c50c78807ab7a2052b80edecd675f96f58fb0a2150937ab0dff7d2afea4a"

  url "https://github.com/gary23w/torflix/releases/download/v#{version}/Torflix-#{version}-mac-#{arch}.dmg"
  name "Torflix"
  desc "Stream torrent videos while they download"
  homepage "https://github.com/gary23w/torflix"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Torflix.app"

  zap trash: [
    "~/Library/Application Support/Torflix",
    "~/Library/Preferences/io.torflix.app.plist",
    "~/Library/Saved Application State/io.torflix.app.savedState",
  ]

  caveats <<~EOS
    Torflix is not notarized by Apple, so macOS blocks its first start.
    Open System Settings > Privacy & Security and click Open Anyway.
  EOS
end
