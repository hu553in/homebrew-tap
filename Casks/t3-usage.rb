cask "t3-usage" do
  version "0.2.1"
  sha256 "23078ba26b5a2ad87cf5f27a4df7f768f4208dd92a5c94fda03c547577265d03"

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
