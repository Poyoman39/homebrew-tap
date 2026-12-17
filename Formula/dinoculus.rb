class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.22.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "f2a2b3857571b69759e0bdba5699a20182665190f2a2d9bd354f92df764211b1"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.22.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "8c6f680cfabd2197f8e471c2b3219c7d8313ebe77a8c3a1a0c448aa4581f13d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.22.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "33a3527493d38704e672bf5d3ba2bec57354d5772269c7c1e87c3337cd7348f9"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.22.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5300ca66d31c867c5b553ee271879e0dbb6c8891c1b12e4ac6f2b16d21bfb29d"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
