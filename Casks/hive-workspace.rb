cask "hive-workspace" do
  version "1.0.50"
  sha256 "fa0854eb67147c97e019347a742cc1ba04ad5409f4a2acaeea4611490f67a696"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
