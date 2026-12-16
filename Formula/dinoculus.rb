class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.2/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "0bc09b87c41cbcb14e3f3490a1cf0eb9efc387e40671df8c25c0b4e99456816e"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.2/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "312efa9ffd55dc676ebd140bda149e5de6b2476e0eea582d4ee595843ce8f95f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.2/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f9d7bcb6dd1f8fd6ceb097fe801317915aef6e54f715361ddc9ea0376483a4a3"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.2/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d302febd9da915626c1f81226ee83d11d5623370986cd11ecca33288f11555a2"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
