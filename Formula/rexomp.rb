class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.48.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "8983ed5643aa2b70a9da89781268304c2fd35e4f6b76843e499f658bfc99b036"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.48.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "68891ed2aefc9e06cfb048620fb90399dff862feb2c07b955aa9c7a1a430f0dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.48.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8d78ff305d748664b9432b63ac671c0272db1bb8c588ad9832302aa089838ab0"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.48.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "44b426ae87ef596c5a58adce028df518ab54b05c89abc659a428e0c45d91ae3f"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
