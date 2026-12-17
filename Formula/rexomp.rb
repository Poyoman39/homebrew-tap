class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.1/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "a9aab099312dcca0796d26f36c5f381aa064e5486781f575dcb37de7c6f552d5"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.1/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "db6c6f548f48ea5b7bd8267a1d4a7adc6935c1479f939e274aee921b6ea2e0a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.1/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6241cf49631a0b5fa12a8ba6e391a6511919292f021ac78f896df144daec22fd"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.53.1/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "41299e6242a143c27f8c8ee5627d55e34a95564f16daa7a7b4b58d1fb23e58ff"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
