cask "hive-workspace" do
  version "1.0.75"
  sha256 "7c9ac4238c3043de17382229a39fbe947d22d055888621f27783eeb36f87bda9"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
