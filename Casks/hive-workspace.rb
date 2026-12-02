cask "hive-workspace" do
  version "1.0.61"
  sha256 "1bee28e450e4b6c014a961083041e4534a7fd5ad4a4c327c380a2a312417d8c0"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
