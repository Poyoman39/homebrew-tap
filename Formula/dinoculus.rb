class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.21.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "e60507682ad83454e05a5aae50f10c7cd973cdfe272bd1bd039383546c5e8940"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.21.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "eae0892b3f9b64703c57cbb73f34ee581b2e4b646dd8afd7b46800e94d8a5b25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.21.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "eb0c463e3b62344f6311ce4a13512658516939244bf35a4ad3fd591699923dc4"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.21.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b5abeb033393e7b7378481d1dbaa64cc3c181366e3df9d947fd52ba96691884b"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
