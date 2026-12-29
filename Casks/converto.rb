cask "converto" do
  version "1.0.3"
  sha256 "312efc003e7e101619ca9a60bd02e81e6f63f4f6451a7a90f36e2d12d5c12d48"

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
