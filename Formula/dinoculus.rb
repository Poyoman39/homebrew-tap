class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.13.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "9389dfd2e45a26706a20f9cb31f1e8a075919d8c322708821810ad47c8358332"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.13.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "aa1eb0ff14cf50ba543881fbf6919ab416249cca73ff7b51ecc6d37a0bd09851"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.13.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "15e14d1903fd6c5de9cefff5437f05e021240650a81a6e01124cc515a7741a04"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.13.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0029fb345e5373dfa14e619cd2750972b700106e8cf49effa9ec2ded7a34865b"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
