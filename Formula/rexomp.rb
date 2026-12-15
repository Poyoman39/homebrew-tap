class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.44.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "7492a0b556ba060174e5e9c126d770c4e7309a915b7e7ab6c0697a079beb4473"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.44.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "5d06cd86874f75e6587d713fac14103540ad79af32b07c01baff7642f865008f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.44.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2dc5fe63ca039619bab75d01bf39e15ae97f66fc81f5a3ef25d4e38002cc2ee0"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.44.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "70bb2ef93e7a2f9e446e94896790ce8f602055bd0f77ce5aa2f708cf0067a1e4"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
