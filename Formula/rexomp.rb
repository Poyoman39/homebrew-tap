class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.51.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "3a18a00e13a6706605c4d68679ce091bcc4b0479029ba9b8a3fa7d3c930ce5e1"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.51.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "369ecb33ac0ed9bc3ddeffc1fc31b928f1a8d2996e39060ed960e9d51cf6bf62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.51.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f0bb5eda5fe23fbf92ce5f44544c37f6eda5967d3c678977f3013ae197ea6697"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.51.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "65429b37d7ba736a2c87699537ea594c43ceb0b372c917e042a8a25b68f0df76"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
