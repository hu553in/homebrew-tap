cask "gitidk" do
  version "0.1.0"
  sha256 "c53f249711c1031608a462b117c0a0a144068d3822878f5cafd5a466d0e5e631"

  url "https://github.com/hu553in/gitidk/releases/download/v#{version}/GitIDK-macos-arm64.zip"
  name "GitIDK"
  desc "Git client for reviewing and committing changes across multiple repositories"
  homepage "https://github.com/hu553in/gitidk"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "GitIDK.app"
end
