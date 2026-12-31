cask "gitidk" do
  version "0.1.1"
  sha256 "665ee7a56d730adba09929ae331fa55a93ef7330267176a464f2c30c54978dfa"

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
