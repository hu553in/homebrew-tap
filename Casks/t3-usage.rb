cask "t3-usage" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/hu553in/t3-usage/releases/download/v#{version}/T3Usage-macos-arm64.zip"
  name "T3Usage"
  desc "Menu bar app for live usage limits from a local T3 Code server"
  homepage "https://github.com/hu553in/t3-usage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "T3Usage.app"
end
