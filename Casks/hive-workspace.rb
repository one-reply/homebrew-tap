cask "hive-workspace" do
  version "1.0.81"
  sha256 "cfdd3598155a271217425c2359447c992c5d5654e8333e212fc0958b820b2995"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
