cask "numr-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "4732d21d45062a582c8b47346ea13d2bc95b2b875bb9d8f8551a2b50896a995c",
         intel: "61169ef40cb12ba54ee20a225767fb9627f56892929a46841e01bcc4f131fdaf"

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
