class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.15.1/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "b6ba3427e0625bc4c13177b0f7977c5c6c83dd4b04cb4dd8fc2cee694d722efc"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.15.1/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "428c84204076dc0d9562b90a012a68b482ee23919f5abc355213a0eae833139b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.15.1/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ccfbb804edbb50dac4f8f004e4cb1ba68b53e553c2779700796982b6ef047342"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.15.1/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cfecfddb355be0d879225586d144a0fa01a2effa9ed78795c33bc462a7adf69f"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
