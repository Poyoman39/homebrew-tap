class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.15.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "69d5423b5095724d64b8aa256308be02d754b3f3692bb2b15fde2a57159bcd7b"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.15.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "081f9f89a6e2be9b9b606be89e48cdfa6aa3d69a0a428d8df0c02b6b1bd29dc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.15.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bcc2d1559978fa3eacc3861e7c2c4693818d7b68ef3a2e798deb9e0056bf612e"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.15.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0e33257c33935619dd51c27b70d350f0bbef3baca1be68f008a189ac945a6fa0"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
