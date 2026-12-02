cask "hive-workspace" do
  version "1.0.58"
  sha256 "3743ea89ca42d2649e76390d7978fdd6101f421c865ca4a3819877b0251efaef"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
