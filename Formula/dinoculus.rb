class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.18.1/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "360dc87c296e06b2f65b3a06b52a8cf517fc962e24f4dfdbcf3ca61e9910a9fd"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.18.1/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "b56f329fb6edc1f52c0e23859b1841ae2f857d8098a0782d9a0788a125885ee7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.18.1/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0f072e16e3648d69b4bf9ec2ce4e1ed04cb1e7c6fcc4792c8ad260124759d3ee"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.18.1/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "84f4ace76fecba652bc6eb09551dda37f94e976ca9b41934eb936daa5271f6fe"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
