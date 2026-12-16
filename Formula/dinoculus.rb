class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "54123414412895851a64881d8feff48e98ca6967d31209a12eb5d37161d49ea4"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "157ad8cd6671acda5884aa5607784240a2d26674c66ac9eb506d6ece7353544d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "af2941564557df0258853e086e8687f7ab1a06eafb4245abb2fd47a0bbdd22e2"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.19.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1e80ef14fff39427f8c85426615fd38838e3192928ad03ff61e7a732103b3d64"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
