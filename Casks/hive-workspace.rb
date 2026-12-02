cask "hive-workspace" do
  version "1.0.60"
  sha256 "1993011d3c408ac95fd922d7257e8b8863bb057f4cb0ba32ee716774abdf5511"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
