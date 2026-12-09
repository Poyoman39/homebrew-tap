class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.34.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "33a116ab3900aaa91c7563d72db5738133fb82922a7f7b4162964a2bebc7e3f9"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.34.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "dd5e033db86d141175766da1609f1ce5610398c11eb2da0365d2b035a5849461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.34.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7a56e4a1b041a9be942601da832bb539716d5635467bb4e92121d9915bcf2319"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.34.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d704c9427a7accddff1b1baa7763a7c59ec44096a4e21cbf83d99c833d1e470f"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
