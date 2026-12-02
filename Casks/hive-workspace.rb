cask "hive-workspace" do
  version "1.0.57"
  sha256 "6b38d264f765336394191fc8506282f4396f2cdbeedabf3dc31afcdd342bf1bd"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
