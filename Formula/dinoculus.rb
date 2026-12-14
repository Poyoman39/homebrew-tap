class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.12.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "0646bbdd77c585e8d3bd8c917debc7dd97f14a096881f070874761d46ea2ab06"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.12.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "5bee538128c849b0f254bfe3f389afc18b5f74b2c9dfc8b1542a6fc76b24a676"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.12.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "281e6dc46f7fe06422b79203615af9e515f3a0df99ec57afe4a2d37debf329bf"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.12.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "da00cced39fc639199d620a9423321c721161d02b4c9bf4fa4e1e9cb8cf41411"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
