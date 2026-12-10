class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.7.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "96cd0e740b18040ee08b4d9955e90ad17e28d3c09f030670e4ee4ea31e86f5e4"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.7.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "eb22c5a9931eda1d310800ddabe2628e115ebb7b758e291f9466c4e8447e2301"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.7.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "726a24b3d68fcf719dc026ba239683803a580fb70c2f6d027b21affcede10478"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.7.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "097cc51a314494f36f1969ad07d36fc4dc30ba4ec158274ba5ab00b69d42b977"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
