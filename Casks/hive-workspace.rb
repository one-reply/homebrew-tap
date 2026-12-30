cask "hive-workspace" do
  version "2.0.2"
  sha256 "0ac19f65123a22260ddbf350a56a165b7cee1acb61f2a4282454bdcfbb694a59"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
