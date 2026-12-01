cask "hive-workspace" do
  version "1.0.54"
  sha256 "429c9010ba660700872f46efad83320689b06825efd2ca89a5455bc8b8041f12"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
