cask "hive-workspace" do
  version "1.0.87"
  sha256 "0372cf6d6db0cc96213df4b18db4c2d0e038149baf515d574b3417b1c361b8ef"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
