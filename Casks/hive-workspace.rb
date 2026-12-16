cask "hive-workspace" do
  version "1.0.85"
  sha256 "a147c016866e37544852be424bb3984c695fa74623bdd8787c37b4b46727ee1d"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
