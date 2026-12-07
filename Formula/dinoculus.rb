class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  url "https://github.com/Poyoman39/dinoculus/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "65dbb009d9b087a719610d882d299c50d581fb8935d1551de9eb503508d9ceda"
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
