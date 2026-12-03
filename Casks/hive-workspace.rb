cask "hive-workspace" do
  version "1.0.66"
  sha256 "059e926a2faab5c6701f13fbf116b617ba877546501b373cc7521f8065b294d9"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
