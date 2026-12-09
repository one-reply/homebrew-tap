cask "hive-workspace" do
  version "1.0.79"
  sha256 "192dab10b4a27c3e4c1366348fe98b2686dd4f8b8a420c959b94f428c98a458e"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
