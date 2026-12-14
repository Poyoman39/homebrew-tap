class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.42.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "dbbab95d7e8a1f1e0d406ec9ae54b46ece26c23733fe0d0c70744311fa383114"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.42.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "d1e7d5b3c56e15b57a53944c1e45657b9145823c605f67f8bb4239dd4c5e0ddd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.42.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e91e26697bc4cb05a50b066680aeef1d0967dc3f9a9c00ec66bc6aae60d1feac"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.42.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "22e2923a5795686be0b15a479c05adc07874b7fa3c666c8b6be9f841b2fbbf55"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
