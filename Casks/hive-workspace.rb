cask "hive-workspace" do
  version "2.0.1"
  sha256 "f66682f884248be0091b7d6b6c78e3a54f4b32e4bd2bf61d9d04d62d1f7e3b5a"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
