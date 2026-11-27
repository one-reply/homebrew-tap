cask "hive-workspace" do
  version "1.0.49"
  sha256 "2a7c5409f0e92e95f291ded2a246cb71a6b99b56dec2ebe05da25f870a0e51ed"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
