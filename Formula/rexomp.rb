class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.40.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "c24283bc84230c8d40b8a970a9708af16491b3d8666fb4320457b40789f713a4"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.40.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "750161714c0a3fea589b92ac1e6235530322e3497f37886a7951121c66676f1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.40.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "27beb98843c277996b31282fed1d53ef5ac734cc15718333c47a914b476d1cdf"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.40.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d653c1e3c919792acc8308f67b2f50fc70b2b493eb7507544213970171d589c0"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
