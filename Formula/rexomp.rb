class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.20.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "24793703c1cb5527b213452de5a61df3d748b1bf1ec40ba4ffbc50488d59865d"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.20.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "b980ed1d85cc61bca100502713a1c458c295ad248bf189e67d1eb718978fdca6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.20.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "84bb044deb5affcb116df24585760c72049f19b8c4a8ba4a5eca59f230fff3da"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.20.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f38918263a650bd18981113f5d7378256fa4d42d8e65d965f5550c68b45ba1e1"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
