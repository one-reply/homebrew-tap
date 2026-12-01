cask "hive-workspace" do
  version "1.0.55"
  sha256 "84fa22f1502ee9345b2f378afa1de8665bf82d14f62154975d35dbf13239202d"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
