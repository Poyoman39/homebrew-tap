class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.20.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "3b2ecd30cabba452df63fe2e399d2a43b13ef83d027bd4bf2e05a1d7521fbf80"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.20.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "c1f05f0bf7d29cd147eb5afe50cb21c1558355e1ae054f94fe5de4be4b9d46df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.20.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "59892889a5f35a96a7f717324bdd479273cc4fffcde4ca0e2757a96f4b2a3edf"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.20.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a27db33e3f14ed846cb2cfe0e6201c5a5f530c28806fa24b200a08d820617d47"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
