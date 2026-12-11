class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.9.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "4ceca0a35f97656057f139aa62c3cc5fd6bb803169331d460f742e96f5395be6"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.9.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "2693d4ec6d1de06b834258cd2d781407a7d0869fe662a32f730fc92b913d5b8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.9.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ea71420de51618239f855c6bd4e58f4675cde4d130a065d75f00dc92650e98ad"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.9.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f478f047536a37906168ffb20f6d7148e8fd9d907bf0ae8345511a0b86ec551c"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
