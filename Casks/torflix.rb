cask "torflix" do
  arch arm: "arm64", intel: "x64"

  version "0.31.1"
  sha256 arm:   "19f4969f9d60282950d29efd17ee7db8d6cec470558039cfd8ecbe8f2a6bf906",
         intel: "0590a9708b7a3a9d039edbb6fe27829baf08a59c5c2641306e96f6ffeca4e721"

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
