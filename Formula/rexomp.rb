class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.38.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "c0f5cdd13732928a8f7cb07715ac075a24e25edeae1514984e63a908f0185ca4"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.38.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "4b4833b8b83398a9847d6ef9ba9227a833011a418561f18104288b8e47876990"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.38.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "646ccfa830e5e55f8af603014d7af5d2239b38dc54fb980222539f02af29197d"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.38.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "41436afc935aed8273d1bdcf23bdd937809492a470be55419a68b6f5285755d1"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
