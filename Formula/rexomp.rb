class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.54.1/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "7f8818f1519156d8151be5b5de745bd572540ac8ba02673d04777827d4438800"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.54.1/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "7545d746e6e5933756bb83e273d2a9242008c287f095fbc3c33c8bccf736a21f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.54.1/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6442afad8590190bc0ab6828c0c22caf850e10256a199dcd532c789fb5628e20"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.54.1/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d627cfec8260e9aed64591addafc5e99164cd18020b683565a5019915977d421"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
