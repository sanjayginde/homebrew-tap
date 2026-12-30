cask "dropshift" do
  version "1.0.7"
  sha256 "33623ab24323a172a438a607fbd6775ba555b60eb48a0e56255b3efa92d01062"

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
