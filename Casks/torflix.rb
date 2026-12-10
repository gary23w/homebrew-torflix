cask "torflix" do
  arch arm: "arm64", intel: "x64"

  version "0.34.2"
  sha256 arm:   "635b2f50d9b35a3e65f4384778544e4ee9b16b49b905e2bad9a4989b9d56d522",
         intel: "7ecceb1ec4cf11550b1799bd00bff2aef6a5b98626d90013f6d3731737bd0944"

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
