cask "hive-workspace" do
  version "1.0.52"
  sha256 "365b73951388bd4aece9932245a7302f2a11d23c981b2262f2fdcbc451657558"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
