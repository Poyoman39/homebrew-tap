class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.43.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "246cd3d5c6acb5b4f159564e17269b4903a6cde8d0f988e868df74cdcb5f876a"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.43.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "db46b3299c0617e6c8d13cd852c23a9a70a26dfa4eb89be335dbfb1831b3b9a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.43.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9c275e1c408f8e63765c512b7c650371b8e7d26fdd91665bc6292fe5659c1d65"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.43.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f6c6662c807468c4e4942652f85618d953b3ca59342d649bf005fe997e5a94a7"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
