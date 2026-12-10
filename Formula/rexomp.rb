class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.2/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "dd79c76f31e6e3b7c63217404c14afac965528eb477774064d9af92690006ee5"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.2/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "75b2ea0b7241ec15115bfd2b776c1c900647a1bb608abfe38a4812eb4ab2b078"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.2/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bd89af47ad42031eb2088e2cba588c76d594e496a13bdf7f48807c956e0a5280"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.2/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e2f6ab50474d1f5c494f39f103955a8b374072a8086ac7f42ac5dc79b2efee75"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
