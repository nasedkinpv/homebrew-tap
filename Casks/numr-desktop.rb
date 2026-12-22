cask "numr-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.1"
  sha256 arm:   "3fba9eb824b9e75a4afaa6b1ac40e5ecc8c539b4864e01a4aebdd22cb43321ab",
         intel: "ef438aa30dd1e4194d20015a886af9261115528f84d91074836ddb90c1fe4b09"

  url "https://github.com/nasedkinpv/numr-desktop/releases/download/v#{version}/numr_#{version}_#{arch}.dmg"
  name "numr"
  desc "Desktop app for the numr text calculator"
  homepage "https://github.com/nasedkinpv/numr-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "numr.app"

  zap trash: [
    "~/Library/Application Support/cc.numr.desktop",
    "~/Library/Caches/cc.numr.desktop",
    "~/Library/WebKit/cc.numr.desktop",
  ]
end
