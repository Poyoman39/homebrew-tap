class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.54.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "a5f4f0549f7f5872a12c2040d2f0c0a0a1b2bfb3f885c4c0c07b959f56703f1f"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.54.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "4977ff25d38b4232d6c90e3f521ece8b52c785a6976f42a95f41cd32e436b8eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.54.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "351978c3964a10cd9f6b188204c2402823f86d85a09445146182575aa65a51db"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.54.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ee415fe99b9090ef4c7b4251ddb5caa16c63f5c5a3ab22f2c1cdef35567672a4"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
