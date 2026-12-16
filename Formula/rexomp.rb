class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.49.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "55ce18208bf73269ce875adca192f3cef496f0631da96a23a3d36437125091cd"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.49.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "50a367b4dd62b88fe25cb8d9e0379a8356a7a51ab32f83caeba7fc3dd3c258c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.49.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e3d02ce95a69d61b9b30f72f590c99291cdd554a71f8b2548a2940078a130bfc"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.49.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ed2c98d21f14d990a5d29d7404eec0fcbccea79916c16fd414d0f285e1dc9029"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
