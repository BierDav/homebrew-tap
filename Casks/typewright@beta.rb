cask "typewright@beta" do
  version "0.1.0-alpha.12"
  sha256 "cccbc2683fcee4862b322475abb71eb2469fb691bb03395e392a3f62123df2b6"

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
