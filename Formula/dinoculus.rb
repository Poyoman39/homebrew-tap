class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.5.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "7f9fd8142786125aa25bec316f3b664a1e0dfe80104f20982e776456d8222ae0"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.5.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "6fa1faf57457acd842f15a615785721f41c52ca5d1fe7fd93869fb12288cb3e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.5.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3a6addac1c00146cbcb665adad247887e8f1aeea07d07fe9a52c63972a956d68"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.5.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "18296ae71d2cd4f71c35d69add01d8a9f6be0b46cc7728bb19dcdc884ec3908e"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
