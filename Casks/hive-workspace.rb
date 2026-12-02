cask "hive-workspace" do
  version "1.0.62"
  sha256 "38d9629d559b34d0c3f290b65a7c241678998ce3870adc107c4ec9ebdcf8c970"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
