cask "hive-workspace" do
  version "2.0.6"
  sha256 "4df80614bfece526c75f6d3c9390af91b0e812b21aabcc2c4be87e93b9f259cf"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
