class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.36.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "6241906dd13f759f8a816ec7bc3d4d73f9a7300215ca21ae414c202ff1636532"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.36.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "f770ae990f7f95e622b697f574e03cb9005a78debf38cad153b333f9ac18b0a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.36.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5c9bb7f835079f8585e468ace812b15eddf2846b3eee6d955d77d0de4730b776"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.36.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4586f5753b462b2756a2e29c9a66604d5d98a2e92ce5bb1178752012d9792d42"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
