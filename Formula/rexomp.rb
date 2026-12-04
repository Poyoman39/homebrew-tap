class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.16.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "27b189c32c935ed9e3dc6155d9ca9d338b74d631ed8659f58562f4435c1b1a91"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.16.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "f4fc69070a61b27f1925945ce016c9d98e7d06aead56bdc0dddfd2722a33c2be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.16.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0d28ff6cdf7fa3904ac157ed66d68829924e3aadb5c51799a3a04a3c1dbbe58c"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.16.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2f2e7a0e0e597a8a8656fd0063332443cef73ae75490239b47ddd1ced21700ff"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
