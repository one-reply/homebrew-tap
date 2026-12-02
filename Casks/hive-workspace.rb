cask "hive-workspace" do
  version "1.0.59"
  sha256 "15cc7a7e639ebb4662002d47a5789f40c8900d8938b5b669619b868cbf1f02b4"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
