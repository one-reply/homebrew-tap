cask "hive-workspace" do
  version "1.0.48"
  sha256 "91a3dbbd6a2c6a9ca3b63a1214a0fc4bc2611290e72ef7fcd33cc93a6378b582"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
