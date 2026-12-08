class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.29.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "72a9bcca4557280bac0a657fa7075d0b8ed39c606153295350fc2a7d9e1a91ac"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.29.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "6cb82c06eaa9f132efb535f598d1aa2468db65afa9a724445ec845ba7115b16b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.29.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6cccb81e0b795aa71127f4f71399bf96953c71460d227514f3cba8343d9ddb13"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.29.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "767125e1c09650c4c43874c5ac125dd3e08b728f1be6eeab4cfa53a0d116bc3c"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
