class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "0b614981208315693b8445d79a3deb82d73d40a7f1004e890384f4f3855cf68d"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "c5eec84c5a9c1ec94c0d795a1f74e6ab285915770341b7bcc75391f51364d987"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8b7588e18823b7082112daea17fcbc79fbd067654c0bda93c125b09a25f1e357"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b3f90d7e08640b4730881dafe2080ab6156566ddd12bec630ff4f3c1258bba6f"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
