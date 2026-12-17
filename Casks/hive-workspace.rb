cask "hive-workspace" do
  version "1.0.86"
  sha256 "21c31a9cb289d7ff783a8c95aff17e2007a25c3764d425255e609e5b09614e17"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
