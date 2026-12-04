cask "hive-workspace" do
  version "1.0.72"
  sha256 "a8fbcbc41619ea4a61a396797a5b908d52879c9076729e36ab164cc93ec6f5f1"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
