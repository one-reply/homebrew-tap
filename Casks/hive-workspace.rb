cask "hive-workspace" do
  version "1.0.84"
  sha256 "35a79c9604bded7e001ef0f8211ce77e851200f6d05ebd443ad0aae7612fea3a"

  url "https://github.com/one-reply/hive/releases/download/v#{version}/Hive-#{version}-macos-arm64.zip"
  name "Hive"
  desc "Native workspace for AI coding agents"
  homepage "https://one-reply.github.io/hive/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Hive.app"
end
