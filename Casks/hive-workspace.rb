cask "hive-workspace" do
  version "1.0.82"
  sha256 "7a18130181aa482062ca6d5d811c2ac8f2a4ba6f36cf94c5a17ab39819263608"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
