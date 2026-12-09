class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.6.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "de31ae71448966e9c8cbd6d85d0d16a6e50b6691d3161e32bfe5be2b072af44b"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.6.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "a45a1d90110bb5b850701416417f52e61b4471bd727c33ea98ac8a1538c3b905"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.6.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "08cfb5749b9704143ec83a70609bcc0ea2fba96db08e3be72817a3e6cfd10e93"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.6.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8b5a119cc9fe5a33528f6fa8262d1b35a7333319839f1fe4088f013412ada71d"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
