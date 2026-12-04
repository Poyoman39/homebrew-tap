class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.19.1/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "be14322d377d41aae3199b69c077a5ff48ebfa4e90c12c255013b7ce1dd49724"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.19.1/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "4d9ef075b4160c47e79805625c85315363cf385a1a34864f7a10b167b37a7191"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.19.1/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9a5c0e424e16ea8c41735247888bbc1998dcd66d2ee6f6ae4f00c6876cdf33dd"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.19.1/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c58d30b035dc2e07647a7125304b231f7c821ac1169a7c4854d4cd57b9bac303"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
