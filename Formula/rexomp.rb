class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.50.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "b5e0a0151111d50159f7f76b4bb9c48d276180d6b70c77ccf5bf162b77cce62b"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.50.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "7c23d69f310bfbb8638ef5d1e52a2741921c4beac357dc0923ff6fdd6da7695d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.50.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f7ba4cca6f41baa49ac15fb38cf84eb2520951dffa29d2f0031d558118e2983e"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.50.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "49ece78517bb9f79f9be9228fb932d0650708e85feaffb5414a59911107e4772"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
