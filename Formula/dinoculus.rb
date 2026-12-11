class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.10.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "e79d934e11b1256b816d07a0779a34bbb0ede0018539ebcd672cf639212c064c"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.10.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "5c92bb2c1f76d470afdd0875f63e4a93b93e644eb69cdd54db17f0819e094f8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.10.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "962ecc1812a5b27c3b9ea654f2994bae797c89876b9f4bcd19747ae8a69990d1"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.10.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2e2088d05a8bd5fe9ffcf8c604635d25754683e8be108f9bf53b22a4d0fd29ee"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
