class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.39.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "b5dfb08c55f65172436006817b6c12c17d289cd22ffb4984613df04ba9e123d6"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.39.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "caa5419b6d1adb39f2c8641a691a1d064083ecc08cbe435882d8ef84938ecfc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.39.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8225ef2fbe893ae8a6727a83a699571c3610db6ed48fcb0278a8349e3068babd"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.39.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "117e781e91eb86870d1167e259f5b910e4d39559d1592f5eb7fc6f0316c23e01"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
