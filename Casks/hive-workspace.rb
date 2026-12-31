cask "hive-workspace" do
  version "2.0.7"
  sha256 "9029411f2fe508e36112ac2cbd1c62268431d2e0f3135d5c0320389f40eda00a"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
