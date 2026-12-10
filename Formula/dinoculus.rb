class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.8.1/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "81da75259d56ac1e3539f0220158a0148a5b180f5d8166f5bb91bbf259b6dbdf"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.8.1/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "ad1a60be3310112165239131910e1e7b49333b156db9ef7444d14746091d2408"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.8.1/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5235d47f475193014d56c91990ae2fd2428f3efc6a885df6d5ed8c43f1bb4763"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.8.1/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "67cb25d86015cbdc1674726d2eb79d0e98d3b1299096a17c617d0e4d76fec28c"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
