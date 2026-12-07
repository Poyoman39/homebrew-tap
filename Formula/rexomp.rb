class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.23.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "6d022a096209a5a88c571e8770998c02edff6e6ee97e06c9b4a12a7ffe697dde"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.23.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "7f04156cf8bafee039841b593743049aea7856918c49397d72a20db0e2477c4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.23.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6dd8431143c51a0817c107c27c20674557aded70b84896b77302a48d507c1324"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.23.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1f175fb0cc96deaf405b7c001dc9320e3bf263294df0b746aa119ffab58855dd"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
