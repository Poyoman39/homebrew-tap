class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.46.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "8a229f2ddf9b6870852d91ff52d71e6dd650ed804e087cc1b71b91782d9dfb03"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.46.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "6683f46629fb2037ca5a117ab515cccaf837cf13dbf12dad8908b0ee40ba9d3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.46.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "771ab90e89ab3d35cb7a7dc96b59fca0859c3ceec86d00eb18e67b36a938e6c4"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.46.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "51e4ef957efc0149a20491ee00f7aad6b51d57cd5a3326dbc176c47677bb3f97"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
