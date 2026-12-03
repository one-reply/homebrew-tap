cask "hive-workspace" do
  version "1.0.64"
  sha256 "b6c649e01b81b97738b97c7983e67a36e6802e355c508b2059a0481043d8a47b"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
