cask "hive-workspace" do
  version "1.0.47"
  sha256 "bf9a4bdaf326cbee00d69f4c685b4e629ab627828df6045c6e2f01d3b82963d2"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip",
      verified: "github.com/one-reply/hive/"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
