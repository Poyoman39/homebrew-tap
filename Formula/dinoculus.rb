class Dinoculus < Formula
  desc "Native code review window built with GPUI"
  homepage "https://github.com/Poyoman39/dinoculus"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.8.0/dinoculus-aarch64-apple-darwin.tar.xz"
      sha256 "94d601aa9c3c71f1bb6b817c7b738ad9ead4e8adbe496e9d74f5eeec3cc4ae26"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.8.0/dinoculus-x86_64-apple-darwin.tar.xz"
      sha256 "57917cb0a08e0ad8d9e13ed15cb8b78104b132cd4516a582888626d68eb3aedd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.8.0/dinoculus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "793edc6ef58893b1b2601e2fe488f2a32236c45ff526ada206837b675258ba74"
    end
    on_intel do
      url "https://github.com/Poyoman39/dinoculus/releases/download/v0.8.0/dinoculus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "edb4fcee327b713bf08fb39e2fb29750ab4416f1ce53d13dddb1542f942966bd"
    end
  end

  def install
    bin.install "dinoculus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dinoculus --version")
  end
end
