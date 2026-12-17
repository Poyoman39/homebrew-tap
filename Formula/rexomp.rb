class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.52.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "09970caa521292a2cc3dfdd9b61b249794fa5473d17fad5d1a9a9f7bfdff3f70"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.52.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "2aa7cd00289fdb1d97df6cf216979022b97257a0ce1eb6f7ec0b5550284e4262"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.52.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2983689e9db5e9419b17f7e7fd975c9ab73b602f198ab5c085bdd3f9891b8ab6"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.52.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ba720aacf272fe6c1ee8f2cd5d60a5fb4960fc2ef3c221b6ff0e637331fc1e14"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
