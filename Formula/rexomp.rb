class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.33.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "499394eba9472de2496f43aa60cf376483ad54b6efc9e3ed97dfe82ecdaf1d4e"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.33.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "0a335599db06a1fecd899ee635b91ffd347c041f70dc74d287d9a41f1f900e14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.33.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "330708ac0b471589cc57a69dca546b2ef1dc071d2e349876ddaa6fde7503168d"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.33.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c3cb5264c8651bad3333b6cad6223450e9f5e0cd66cb7720d1422b18a44e7ded"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
