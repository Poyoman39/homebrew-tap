class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.1/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "8f28f9d2e264d4f64c62ff6ee00598840720759ef534141111116dfe127b0517"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.1/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "57fbf30decc31efa8f5e4686ec150054b7c6da0b47358e4d824f2f7c45f53446"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.1/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "90b18d00a27d5e2dba00f8043ca6aabaca0f07f5f80ec19c9be3161b7260b415"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.1/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4f7b21df8fa9ad132d0931d530c9fe8fb8f00602222e4bf2610f36cf6a38e853"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
