class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.17.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "f14f6fd17227db10e05681e573f51c1a4e7edb4fc8eee8fe97b34713562ecb65"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.17.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "d1ec70a7c77b187fa18a40c3b3416bfc1633631870a160c349301b591585bf4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.17.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "82131d2cdc9d220468d68bbdcc0f0af8951f83fcd476801a0961c781ccfc248e"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.17.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9631067dd96ecba6e768bcc4d81c8a28317659454e7bbcf15c0a5ba4b0094a30"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
