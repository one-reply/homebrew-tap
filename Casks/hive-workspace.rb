cask "hive-workspace" do
  version "2.0.9"
  sha256 "6b0add21015454c6e88dbd5a0e08eee5c89e18b54a29d2a3913b02cbedb92177"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
