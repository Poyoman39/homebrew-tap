class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.24.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "cf60ed8ba43989a284ec2de5385bc6b35d0d2961987c31a29cbdd90f1eb7a13a"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.24.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "950947072b04d8e44aa992e449ac52ff8ea0d8665adacc7b06a08cec0b3f39d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.24.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b68a4c8fb0aca5333781916f927250bc0d842ed424e9b96faa9a48fcf254b044"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.24.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "72faddfa838987b397df983a8c9986989b51662072c3545a15bd26793d122d9e"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
