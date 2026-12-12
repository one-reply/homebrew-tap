cask "hive-workspace" do
  version "1.0.83"
  sha256 "3dbc1748fbd36c1a22a7c950fa9b5ab9f715ad67ab2e3ef843d02fe150e76254"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
