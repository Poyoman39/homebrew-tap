class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.31.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "ac00d988c6aae94e63038199bb1dfdab2745943f77ba8f9d2b56294446bcea44"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.31.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "ddb1f089781868b7d7da754ee18c404cdc1bf4d0a50b80b249c06201beb34b2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.31.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6dd4c79be235af97abe6938aff33ecfbe1be8e9dd6f776d633b364d758b9616b"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.31.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ec924f7e51c491848f858c7e123e05cfe51ab098c6b83252969be118a057343"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
