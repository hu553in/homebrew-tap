class Garrote < Formula
  desc "Native process and port killer written in Blood"
  homepage "https://garrote.hu553in.dev"
  url on_system_conditional(
    macos: "https://github.com/hu553in/garrote/releases/download/v0.2.0/garrote-v0.2.0-macos-arm64.tar.gz",
    linux: on_arch_conditional(
      arm:   "https://github.com/hu553in/garrote/releases/download/v0.2.0/garrote-v0.2.0-linux-arm64.tar.gz",
      intel: "https://github.com/hu553in/garrote/releases/download/v0.2.0/garrote-v0.2.0-linux-x64.tar.gz",
    ),
  )
  sha256 on_system_conditional(
    macos: "469d8f452da6fe145097900b2c0085857547726e64376712bd89088abd597af3",
    linux: on_arch_conditional(
      arm:   "b6f97766767d10f7228bb449e934bd124c3c5c8d99162323dc9ddcaf584ab059",
      intel: "08b5d53829a7a36540246dfa586963c5476978061f5cba6a770bb2e70d3deb07",
    ),
  )
  license "MIT"

  livecheck do
    skip "Updated by garrote release workflow"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  def install
    bin.install "garrote"
    generate_completions_from_executable(bin/"garrote", "--completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/garrote --version")
    assert_path_exists bash_completion/"garrote"
    assert_path_exists zsh_completion/"_garrote"
    assert_path_exists fish_completion/"garrote.fish"
  end
end
