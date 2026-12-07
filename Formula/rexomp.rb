class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.25.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "05bca47add431a235759374669adaa252ad11816d400293e827cd7f9488410f6"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.25.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "c3d382cd8096259ca44ad51485db4cbeb5e453f1f0d386d371809a992162be72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.25.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "05cd0b3f17b443c513f4d3f17cecb4d54fefcf7301df279676115710183f919a"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.25.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3df23792620752b797b13d898b43601cf374048c7b13cf3aca23bcbdf3e7d801"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
