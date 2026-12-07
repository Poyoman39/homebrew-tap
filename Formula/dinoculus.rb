class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.3.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "85619491ee2ee14213df0dc70ccca129b5a3ba57dc6a1f92931946eddd4182c9"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.3.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "27c66b17f4d73da1362f3107c9747a935ec86139d9e5b44d9a40e99713bc99e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.3.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "47d19e7b09763e3cce0324954c973b9b37b077ddccdde4f467cc42ebd670fa9b"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.3.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "52ea658502b78ef0b39568f719891cc067a4a9f3e74168ecd070e09c5c091174"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
