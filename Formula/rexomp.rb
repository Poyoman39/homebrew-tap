class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.45.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "093076e206bda1fd53ad9d4674cd323e8d38d58c1885edf8f99c9c97c077b888"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.45.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "d57cb05d05e80665020eb7a5ffd0cddf3975478c17720ea70a078f7351cec7ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.45.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "77a565825923c63e2730ae4d56c4574eb8e744644c6871d39bc53ffae02a987a"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.45.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "20f3fb4c4ce13e9b07d6442f70766116f5e48529d2d3a3417af15f1ff7eca6de"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
