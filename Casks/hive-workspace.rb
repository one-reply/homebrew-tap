cask "hive-workspace" do
  version "1.0.65"
  sha256 "6af76b5a399b6d8e1b1593d4606a6e7b59150b2414fe81918ccab7f410344d5d"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
