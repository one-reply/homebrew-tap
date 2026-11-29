cask "hive-workspace" do
  version "1.0.51"
  sha256 "88249e71c6e4c7e9df4b63979c14a1cf5c91a46b9fc7574f5dd80d0a59004c71"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
