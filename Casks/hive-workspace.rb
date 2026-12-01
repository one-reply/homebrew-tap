cask "hive-workspace" do
  version "1.0.56"
  sha256 "307454a311d1e9e67e8484dba712199c958a92164c86308285d046e3565d9f1d"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
