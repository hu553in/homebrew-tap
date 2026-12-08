cask "no-sleep" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/hu553in/no-sleep/releases/download/v#{version}/NoSleep-macos-arm64.zip"
  name "NoSleep"
  desc "Menu bar alarm with wake-up checks and a local MCP server"
  homepage "https://github.com/hu553in/no-sleep"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "NoSleep.app"
end
