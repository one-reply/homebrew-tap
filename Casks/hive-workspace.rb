cask "hive-workspace" do
  version "2.0.4"
  sha256 "305334cd9e38325bd8d2a357a6436448716f2ed3e5966a5a00b3810ed305918c"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
