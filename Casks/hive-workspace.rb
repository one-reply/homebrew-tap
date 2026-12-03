cask "hive-workspace" do
  version "1.0.67"
  sha256 "67a0020202038a78b736f227a672239b0833815a50b6b1356b0e1d3af4839b30"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
