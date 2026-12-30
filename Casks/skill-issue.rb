cask "skill-issue" do
  version "0.2.1"
  sha256 "1f3110d33c0c8344fde16bbc77fcb3480361c4523b7d04c487254314f19d89bf"

  url "https://github.com/hu553in/skill-issue/releases/download/v#{version}/Skill-Issue-macos-arm64.zip"
  name "Skill Issue"
  desc "Interview assistant with local speech recognition and an encrypted web viewer"
  homepage "https://github.com/hu553in/skill-issue"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Skill Issue.app"
end
