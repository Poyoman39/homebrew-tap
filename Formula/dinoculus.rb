class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.4.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "f650b47aaf1ecab1a148ba08e96c866821d61e734ac4420d428ba5836bc97c3f"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.4.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "b894eae2fbcdda2d9ea58a55982555eda0cee437f5d281b32c4f6e1bb01fce1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.4.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8bcc64826c6db56805bc97c63e0cec9add0c0a952259136bed85622a9095545d"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.4.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9ee1ae7a74cf7ef933651cae248afccf29136f8a35b2ef96508d62b4572065c4"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
