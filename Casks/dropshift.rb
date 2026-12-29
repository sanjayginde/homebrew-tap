cask "dropshift" do
  version "1.0.3"
  sha256 "312efc003e7e101619ca9a60bd02e81e6f63f4f6451a7a90f36e2d12d5c12d48"

  url "https://github.com/sanjayginde/dropshift/releases/download/v#{version}/Dropshift-#{version}.zip"
  name "Dropshift"
  desc "Menu bar file converter for images"
  homepage "https://github.com/sanjayginde/dropshift"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dropshift.app"

  uninstall quit: "dev.sanjayginde.dropshift"

  zap trash: [
    "~/Library/Preferences/dev.sanjayginde.converto.plist",
    "~/Library/Preferences/dev.sanjayginde.dropshift.plist",
  ]
end
