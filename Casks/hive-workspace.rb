cask "hive-workspace" do
  version "1.0.73"
  sha256 "9a02c9e0c1afb92fc27f2f35e5d5fa5e953d156e27e391130266f15aba63a4fb"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
