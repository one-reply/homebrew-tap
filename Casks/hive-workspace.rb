cask "hive-workspace" do
  version "1.0.88"
  sha256 "d4fbc1c208bc0143c54e951a6ef490ebddbcaf393c0856b19dcb1c3d3f1de671"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
