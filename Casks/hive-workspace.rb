cask "hive-workspace" do
  version "1.0.71"
  sha256 "38bce23a72d2f76f8d655f19295d353322c6893fcb2d3750b780c0f3633d8996"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
