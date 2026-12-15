class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.15.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "f3b6f75d82ba2c6b63acd4975460477da8f52112b2ea8ad6c3d87a03f95ee2e1"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.15.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "15edab1ffab9f723e2c8277557efbd7a960315f55c5016d593708ad8febcda7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.15.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1b9736dd1a603b9ee74b37bcb1409d528e417f25916d486f18f0aaa8024fd6e1"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.15.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7a815bdaf9aeb2b3f2b70ea9741ddfc19600b54d946e2916129d33d8bebee4b5"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
