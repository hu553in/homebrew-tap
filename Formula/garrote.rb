class Garrote < Formula
  desc "Native process and port killer written in Blood"
  homepage "https://garrote.hu553in.dev"
  url on_system_conditional(
    macos: "https://github.com/hu553in/garrote/releases/download/v0.1.0/garrote-v0.1.0-macos-arm64.tar.gz",
    linux: "https://github.com/hu553in/garrote/releases/download/v0.1.0/garrote-v0.1.0-linux-x64.tar.gz",
  )
  sha256 on_system_conditional(
    macos: "c292b9f2b1f6433bc52af01955d2f2dbbfe65eabf759e836c01b39317e89f73a",
    linux: "df2b0fb203b5219c4af58979528bd9d48a0372cce99ade585663c7d95896f48b",
  )
  license "MIT"

  livecheck do
    skip "Updated by garrote release workflow"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "garrote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/garrote --version")
  end
end
