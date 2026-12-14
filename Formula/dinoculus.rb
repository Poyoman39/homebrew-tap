class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.11.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "7a04792f70b986042744db3d68592b0b518ae1b5837156bff480d0c4e424fe59"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.11.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "ead439720b4b51bbb8948755add42d8ddbe16770f41311528af448363cf636f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.11.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "beac854391f3821988243eb0bf1d0b3758b79f45815c021a07ff8d71242b418f"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.11.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e855a0369faa0cf2ce68075ce20a3ca39d9ef1086d7696f5dd0923f1b2e75f70"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
