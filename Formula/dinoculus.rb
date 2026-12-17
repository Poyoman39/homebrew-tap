class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.23.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "765100cb8b4a4b1cb2cdf8f91d8deda79c2aafe3a6482ebeda5bbd115c12d2fc"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.23.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "94892e28fd61c2114cc49ac1c3d35a5d3246f387f2c013b91b55d2c5e829dfb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.23.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "08051bd953e019ec08f474e932c4d2d3fcdcd09b704a119b2d762a5773f2095a"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.23.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "86e3776de993cc35bb349b5366269420ddde866c11bf551b27a2c3f5126092be"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
