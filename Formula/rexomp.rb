class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.22.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "a31bd16464e177dcd9b0d8762e49f885412a574d42c780d47a37e3fa714908d6"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.22.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "4eae3a99f3e0ab2b7ebccfe227bcb1baeb28748cc530d14493382c94008e7628"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.22.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d4e9760fecac0d9b11a7c2142e2e64ec32e91cae8e7d7a69f1928c1acd3b82db"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.22.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1fa99200a1581ceacd82136255d0da7146c4582ae7e3c7b15afc68b4113bcb01"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
