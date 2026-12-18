class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.26.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "f87ca8fa7da0b7bab3c5eddf255105b85cd4a1d73333dab289de18c92da55ea3"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.26.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "ddd82840c40e3bee4a4ed655fda66b20971106d08f8c8aca151f6e2fd285ac03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.26.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "258be67aab23ebeccd843547ebf432ff8ac257fc7acb05671da5b3772edb85be"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.26.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "86c7d920ab1de09d33d9b3e9a8482b67ad0e2a2d3aae95ac4f3e416a82a87ed5"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
