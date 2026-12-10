class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.1/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "02a2c35515ca34ddae902ba87fd379621ecf4ef07520f6202015e179bdd1fa62"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.1/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "c550be4a34255e3d297f5170cab6216f08aa082ef9c8298ff9f8643a2b64c614"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.1/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "72b1e8ba74d63bc1634caf725d00892fa25f8452290b22b643762962acce96d8"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.35.1/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "08df44b6b0e6768293a57eca5080c7582c4bc24ee97f86c4ce2acd9342b30f6a"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
