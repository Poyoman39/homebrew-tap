class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.16.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "6fe6f42c012b31dc360e70438fb27c7b8ab06ac3842da12f57c61fa735b531e8"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.16.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "648c0ed075507e182f9b960864fd2a54156d6bd75a36eb2298eefc050b6c915b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.16.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2019b9d7edcb4db0ed0ebb2d5d459464d8f80e3f4147ad5cf65da3a1b400210e"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.16.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e5a4b58104834a845e39de55554a936f7d8dd5f41f7f1e0f9fed879d59851fe0"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
