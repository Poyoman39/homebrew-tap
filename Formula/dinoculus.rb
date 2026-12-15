class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.14.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "68207120f4c36ebb47f3c219632d752918763091b46bdfc62f5954769edd4893"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.14.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "083ecae36c2c2ccd67f1697b655ab043f752f449b98b1ef2377c9134db89ef96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.14.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "baae73033e98cd7862642e5f1dc83d82633abd9652db52f62cc95674f35ddef7"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.14.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bd9fcc946ead1905f481ef2cd9c4ca4ecac50e7a4fdd4d5fdae9625fcb4e26fc"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
