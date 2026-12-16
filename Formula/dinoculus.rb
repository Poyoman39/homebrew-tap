class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.17.1/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "4fb8ada4cc1713e6658cf6cc372579702358feaf3427a9e4c8a76c3c2b13342c"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.17.1/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "ecc8df23df6b2d07d0e47da24204a183f8a9605598b589394d48bad02011ce2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.17.1/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "700cf433a18f9ecd7a9a868f7cdc58339d25ade7959a5a1bdddc1769f3612353"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.17.1/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a36727816991e8cfdb8801d6b03a4078d9ecd50f53f483f164870dbc5115dc36"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
