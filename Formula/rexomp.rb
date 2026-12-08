class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.28.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "60135f5756ae0601adc31e86dd0c009521cbc582ea2fc29f230c2037abb7c367"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.28.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "6cb121fb74e1ae58b55647513e717307d6bec504f840d4394258f9f82c3e6509"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.28.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0c82f8c272835040cbada53d77685aea31b184761c3013f887615c5c16069069"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.28.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9d701a6ad49772db828ba15d358924dfa6b5222ceed89e1e38bef0c8b3a18c5e"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
