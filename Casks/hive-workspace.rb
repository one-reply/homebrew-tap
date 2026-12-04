cask "hive-workspace" do
  version "1.0.68"
  sha256 "ddca4664b37622b9ad7fa091801e3fbd69b5c65492bdf8ecb660d53953fb6ec7"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
