cask "hive-workspace" do
  version "1.0.53"
  sha256 "7322c5a58d5754b93387064e084e1b527775de17b19d43d5b0d8c2fa8384b9c2"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
