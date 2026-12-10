class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.37.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "6c45f07e736e0dc47952c3f9aee511f490e65df524656f38619b7cc8116f360c"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.37.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "a2828fd80c282b622da348ba66c1424961f40a2792abc683b5ab2c7b1303d009"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.37.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "565e01ea6b0024ab7f7ae7d92ca2343cd64d42169c31eb81cf6cb63aeda10f22"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.37.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "89260d1dae2a662f68cc23466a378956a00d62426ceaf7cde43d45f4e631047d"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
