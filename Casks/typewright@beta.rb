cask "typewright@beta" do
  version "0.1.0-alpha.11"
  sha256 "9666dc32ae36717e27746ed8798546ac2438fb73973dc609481229ed6b8b069d"

  url "https://github.com/BierDav/typewright/releases/download/v#{version}/Typewright-#{version}-macos.dmg"
  name "Typewright"
  desc "Native Typst editor with live preview"
  homepage "https://github.com/BierDav/typewright"

  depends_on macos: :tahoe
  conflicts_with cask: "typewright"

  app "Typewright.app"

  zap trash: [
    "~/Library/Application Support/Typewright",
    "~/Library/Preferences/dev.bierdav.Typewright.plist",
  ]
end
