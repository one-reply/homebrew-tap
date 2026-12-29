cask "hive-workspace" do
  version "2.0.0"
  sha256 "8f0a781d758a45fe009fab61ee5e96ccc38bf97b97ccf7d748e0f42664329c89"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
