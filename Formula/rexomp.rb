class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.51.1/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "84afd7f256632c9ac23b9b7715fba351b901f93ccec80bbb4908c91c2cdcd563"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.51.1/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "d78003237a7d829a651c4dd05b12a390fc57f7074d6d25757fd5c209beb0dba9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.51.1/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "31bfc8a1895edf377842ac846574f5efbb79d1136051a39d2f33daabe4fedeb3"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.51.1/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a092845f963f53cc0c6d10a43a9944b86aa222ce4a140609d5795115fb6c3b79"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
