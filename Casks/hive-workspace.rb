cask "hive-workspace" do
  version "1.0.80"
  sha256 "3ce74c70985e43e634645bada672d964ef4a3249af0b7c1e4ce8c4210f16e1fa"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
