cask "converto" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/sanjayginde/converto/releases/download/v#{version}/Converto-#{version}.zip"
  name "Converto"
  desc "Menu bar file converter for images"
  homepage "https://github.com/sanjayginde/converto"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Converto.app"

  uninstall quit: "dev.sanjayginde.converto"

  zap trash: "~/Library/Preferences/dev.sanjayginde.converto.plist"
end
