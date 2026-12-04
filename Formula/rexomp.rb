class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.19.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "7f8ed1a89e813def82bcb527adac174297b57d1a07e4952f373dfeedddb3be14"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.19.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "06cd6089d5d1f4f6d18c542c1890d6e809ad8f1b901bc8c62bfe9924426e174c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.19.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4cbad006500e5da0f2aebc63450764eaad53e607c8fb726e285132b4f2dd70ed"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.19.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "72fc015249c68d0b05a8e3de5ccd70f9e21f60e1b866b0e25087c6cd2555d357"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
