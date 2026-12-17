class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.2/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "f90410446646f2edb96f249d0dcc5e02eeada15939e67130390a282b8e517dbf"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.2/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "ce70103ff1b292404f9c7f80d2fa888a9f3480df9f82c36025ce26731daab98c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.2/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8184a4493d54337ab093375a4d2d0f570f23b49b54453d86c18adfaba61d43b5"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.2/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b7f30c362bc3ae0bab4b68d016734456078520e8edd5af3a44dd200b15d7259b"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
