cask "hive-workspace" do
  version "2.0.3"
  sha256 "90bc2ac55e3e2a306a9eb44b8bed91b412e64ac2a0421c92132ae7dd77acbd10"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
