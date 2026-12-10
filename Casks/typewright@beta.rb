cask "typewright@beta" do
  version "0.1.0-alpha.10"
  sha256 "90c4639744b866527a28597701bd42e30360364261928144b5b428bb5b4be42c"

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
