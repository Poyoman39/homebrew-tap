class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.21.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "671bc58d7c7896a7b595b652023cb071fbf5180af72993e83d34943c59b29eaf"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.21.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "e63ee51864a8178c323151cea9e97369122bfb706d10b65a5454e8f858848cdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.21.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "da7c9ddf60e3d4ebebb6647edcfbc0006d3ab32bf8bd61dbf8d273666f230358"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.21.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "da1d900df8f5035a61d9a334b061fc250e48c2cef9a6a59e929f7c0152118560"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
