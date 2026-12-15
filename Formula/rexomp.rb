class Rexomp < Formula
desc "Orchestrate oh-my-pi coding agents in Rex terminal panes"
homepage "https://github.com/Poyoman39/rexomp"
license "LGPL-3.0-only"

on_macos do
  on_arm do
    url "https://github.com/Poyoman39/rexomp/releases/download/v1.47.0/rexomp-aarch64-apple-darwin.tar.xz"
    sha256 "e6ff7df6343f30764070fbc66556bb7164e11667b76f4a82b2879328a49d08e2"
  end
  on_intel do
    url "https://github.com/Poyoman39/rexomp/releases/download/v1.47.0/rexomp-x86_64-apple-darwin.tar.xz"
    sha256 "c4d1136b7f5da431438f7f2643ea5dade4e31b9cd66ea65c4c8b0d4ca39be929"
  end
end

on_linux do
  on_arm do
    url "https://github.com/Poyoman39/rexomp/releases/download/v1.47.0/rexomp-aarch64-unknown-linux-gnu.tar.xz"
    sha256 "4dd9d9e7466f080b034f1509c56c46446c214a60a5731e56fa3a3d1fe266d66e"
  end
  on_intel do
    url "https://github.com/Poyoman39/rexomp/releases/download/v1.47.0/rexomp-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "7a8c3b1ce8ff255eabf29e1950920d3c21a5a1967f4202d284ac98ec2e01e4b5"
  end
end

def install
  bin.install "rexomp"
end

test do
  assert_match version.to_s, shell_output("#{bin}/rexomp --version")
end
end
