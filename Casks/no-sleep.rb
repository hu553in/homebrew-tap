cask "no-sleep" do
  version "0.2.1"
  sha256 "0353633df47e8872b042fd4db2cf86f65016244d581b88cae4cbb9387a7840d9"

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
