class Nelix < Formula
  desc "Text editor for the terminal that works straight after install"
  homepage "https://github.com/Ampoule-Kit/nelix"
  license "MPL-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Ampoule-Kit/nelix/releases/download/27.01/nelix-27.01-aarch64-macos.tar.xz"
      sha256 "e91812812d8a6aeb236501c9da0ac19b33c615326f8d07290188a5f6b8419186"
    end
    on_intel do
      url "https://github.com/Ampoule-Kit/nelix/releases/download/27.01/nelix-27.01-x86_64-macos.tar.xz"
      sha256 "6385261dfa295d95caf4da48af4a978bd1bae35b7285544c6b7f955546dab7b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ampoule-Kit/nelix/releases/download/27.01/nelix-27.01-aarch64-linux.tar.xz"
      sha256 "71b39d7359ebf2115141109e5729201f4db6a895870a7f62356fcd7b90c85f4c"
    end
    on_intel do
      url "https://github.com/Ampoule-Kit/nelix/releases/download/27.01/nelix-27.01-x86_64-linux.tar.xz"
      sha256 "820ef82be2007d4105c8f49e84e267aa505df884f3fecf065a2c2f27ddf246e5"
    end
  end

  def install
    # nlx follows the link in bin and looks for `runtime` beside the real file.
    libexec.install "nlx", "runtime"
    bin.install_symlink libexec/"nlx"

    bash_completion.install "contrib/completion/nlx.bash" => "nlx"
    zsh_completion.install "contrib/completion/nlx.zsh" => "_nlx"
    fish_completion.install "contrib/completion/nlx.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nlx --version")
    # Finds and loads a grammar, which needs the runtime folder.
    assert_match(/Tree-sitter parser: .*✓/, shell_output("#{bin}/nlx --health rust"))
  end
end
