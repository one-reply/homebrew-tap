cask "hive-workspace" do
  version "2.0.5"
  sha256 "a7fe191d0765921c3d581a5f1b184b15853b3347c3d108d623e51364e3163c50"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
