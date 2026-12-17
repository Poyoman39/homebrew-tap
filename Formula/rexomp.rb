class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "624c6dab5e774457881e30278e9d91742943bb3a285e8f3a65583d93839ba9fe"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "cc95e1a43011e70f59a34585cdb0825b2e5f490d43a59778015d7dbafec60aa0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8e461eeaff0576ef0537c35caf382cf43480ef444262d82b7770ab8c8b7b65a0"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "359c5722a3b10af8d12768d439ca1a6aab5ef239eb36a13018854127b6061eb4"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
