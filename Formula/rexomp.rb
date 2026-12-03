class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.14.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "ba2c7ecca928cd1319beb5bee7d1b9055eae93eac60342cdc03c4c1868a32c3a"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.14.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "a7c42069c2677cdef068dbed85b6f12c4385186368dcef4c92e517560e7c91b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.14.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b1cd8ff398de97a8f0f7bb2d34d7cff528883e12057adc2f0288f732702d2e73"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.14.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ee6708a26c029d99e50ff0785d5a2cf77ef6996d3afd3fc38f6fcaa20c8f6dc4"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
