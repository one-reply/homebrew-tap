cask "hive-workspace" do
  version "1.0.69"
  sha256 "5f7b71fc8b74ceadfcaedf7e21f6cb18888a51da01b9b0011a18bedf288f8400"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
