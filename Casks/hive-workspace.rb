cask "hive-workspace" do
  version "2.0.8"
  sha256 "58ff2a69c9146525a413718fc45515a854410989c801950f9baaf00d0680c0d5"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
