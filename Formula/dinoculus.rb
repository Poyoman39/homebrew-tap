class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.18.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "0230b05b4d5d55b1d249c5dff29bc89c0aa7ca580404a4b1d42c2463be20fa71"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.18.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "8f90a368e5a1855439438571799629379c0ca2595b600ebcc5c09148ffdeabc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.18.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "763b21869602682d972429c2397ea27e41a6eebc8e0fc9003c0269c666e9f4a8"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.18.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0d1dd5f47e0be3a5bbb545cdb287f1803f6604f8b70f4ac40d4c9316e20078f3"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
