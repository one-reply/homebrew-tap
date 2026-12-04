cask "hive-workspace" do
  version "1.0.70"
  sha256 "6aa4c17821fd4004ffdf555d422c9aa991418ad11e20970641f3d23f354519d2"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
