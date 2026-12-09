cask "hive-workspace" do
  version "1.0.76"
  sha256 "2f05ff269007c4682925ddfd85c6ec1e54c0870ff6c13d2d066a1fd5c8d9ddfa"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
