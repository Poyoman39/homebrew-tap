class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.27.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "d18f248f697c5e99bc5c6559b12cf77a7cd7d8f6a047b7aeb7c7164101b1d11d"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.27.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "168c442233fb0ac22bf9839ada268284844ffb27dd329816b911338dea23782e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.27.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ef2adf8c67614d9f523d055908a15e25989029179f11125063db020ef1ed9238"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.27.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "618e2131935d51ed0a088a7521d5357dc70ef939a5bf68da9acc257c4ec275bc"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
