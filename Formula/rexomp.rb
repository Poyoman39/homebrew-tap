class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.41.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "29ec7072edcbf1a75dc43271f8ba2d193e94a8538c3ca7389e3ad15fae4866c1"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.41.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "d71ddb0f1eaac8dcd7db248c4840e52f3fd8194ad42f85d3336fe88fcfa583f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.41.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "70464d2b9ecf822e45cf0b4ec2a4b1c2a1319148b9e607576f682c6ca862307f"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.41.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a00c254ac67e716e749137706cee44745e5f40f619364ff9c1607edaf29d79ae"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
