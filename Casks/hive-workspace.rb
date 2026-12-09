cask "hive-workspace" do
  version "1.0.78"
  sha256 "a6eb57641464d9552136d694b5f57d9b01ba78b97371c965eb69d2af65f4c324"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
