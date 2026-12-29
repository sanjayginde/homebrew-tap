cask "dropshift" do
  version "1.0.4"
  sha256 "ad7b3fc4b0e61622a1c7d9e007b7d6f27a8e0503f8d8fa84e78a79a9c026362e"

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
