class Rexomp < Formula
  desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
  homepage "https://github.com/Poyoman39/rexomp"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.32.0/rexomp-aarch64-apple-darwin.tar.xz"
      sha256 "948c19cbf54dfd5a009af2fef75ec2281235e9d50e3fb3cb24cbd4760d8bb7a3"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.32.0/rexomp-x86_64-apple-darwin.tar.xz"
      sha256 "b4dce32b00d4289cb13358a27df5ff9b10f94a6922492a996504f9236f388d83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.32.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6821ee0ff55dd73aeb51837d0228cd0234ba2de9777c0d6e16b62c2587021907"
    end
    on_intel do
      url "https://github.com/Poyoman39/rexomp/releases/download/v1.32.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5749565fedb7e58a15808362906c4893de1b5524cbd37d34beb33e0e0f7a0f73"
    end
  end

  def install
    bin.install "rexomp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexomp --version")
  end
end
