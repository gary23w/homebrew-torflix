cask "torflix" do
  arch arm: "arm64", intel: "x64"

  version "0.36.0"
  sha256 arm:   "b879941e89b60babc406ab2e7312f37aa3f468c35b500bece88423b34ae43592",
         intel: "3c381daff8f9c65971a9d16eb724dbe49a2e20a6a161504fc71241972906cc4f"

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
