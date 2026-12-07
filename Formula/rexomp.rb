class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.27.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "b387e21f4a2e6b577db0b2b6ef3869c96d2bd6442a2ffbd91aeff958d122314a"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.27.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "8bb046991328ff59027fc8af8d118b4ff59a880fa007f99c7e958205cb81ec3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.27.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b56e02e993a5dcc2f5986416dfc9bef7b5b19e8191e1a67dada2f1c9ba10e9c1"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.27.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "75d1f18d16d162d927f8ff9144e68175506868e91b3cf1e746bd767ea443e0f6"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
