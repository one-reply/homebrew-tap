cask "hive-workspace" do
  version "1.0.77"
  sha256 "3a9de3426d6a9b06267a41193a654b5169a91439e97f9a60abf866838d285b75"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
