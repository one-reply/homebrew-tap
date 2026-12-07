cask "hive-workspace" do
  version "1.0.74"
  sha256 "3b7df8259c04940309aece8e01b623f13a8fbc44efe0d59dfa8981d1dc4a3031"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
