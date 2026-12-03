cask "hive-workspace" do
  version "1.0.63"
  sha256 "88253a5cfa2e482bbdeeea8c6149a9349ba8abdaadbe29d2612f2bc40cb52c88"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
