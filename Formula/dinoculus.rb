class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.25.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "0d5a5509b4b71a3fe16f67d52ef7ff5516eb61cffa2ed170d1ba441fa3dd0d22"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.25.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "f3f73573f4896df57a0992f4b95d207c514c7db4a34510d3ad5d9a11a7513319"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.25.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "62814221e80690216a3b0cec1d32cc70ff8c48c0d354d15da1cab3a3420945e7"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.25.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d322f967dda45099909ecc9ca7d8c832a42a3d2a3d9ef520da22574a217b2cf0"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
