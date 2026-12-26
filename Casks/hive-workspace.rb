cask "hive-workspace" do
  version "1.0.89"
  sha256 "f869b0babd85aaa12c88e546283ebf83ad3fd9cf814511dee0ad27e2ac2edb48"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
