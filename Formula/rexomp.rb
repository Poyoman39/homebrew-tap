class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.46.1/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "63c6152546d93dc27b1a044764ccdcbca15160b2069075229ad94c1277e8e2b9"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.46.1/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "2a363e82d428f5b39cf230954ffc02abc78814eef674571f8729d29a6858fffb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.46.1/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7bc75a8b49e809c4c2044728b1e098eb6d73ad43e92dbf02f8e08751dba09779"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.46.1/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9336a13f0321203a999c41ea323ed6dcc86d3a7856625f8baf50a3c8cc89bbe0"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
