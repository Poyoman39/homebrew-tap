class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  url "https://github.com/Poyoman39/dinoculus/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1350e8838f834fbc31a97e840d53ea4e514674ad71a9c7eb4934e59441a298e3"
  license "LGPL-3.0-only"
  head "https://github.com/Poyoman39/dinoculus.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system bin/"dinoculus", "--version"
  end
end
