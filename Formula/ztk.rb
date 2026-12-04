# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.9"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.9/ztk-1.0.0-beta.9-aarch64-macos.tar.gz"
      sha256 "e02a81f373e3d2a26f1db683f8ff5383dd474551571e3c208a6e48360e9cfb37"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.9/ztk-1.0.0-beta.9-x86_64-macos.tar.gz"
      sha256 "0b31e214a9f714b8ea0e0096584d0a09aa857b95108b5d8c316c19876943c1c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.9/ztk-1.0.0-beta.9-aarch64-linux-musl.tar.gz"
      sha256 "4d45be43e4eecef4dcaee06d3edd5bcf638e0a0d9890b837acaf377008a0a687"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.9/ztk-1.0.0-beta.9-x86_64-linux-musl.tar.gz"
      sha256 "bcb4aad27e557a0f41759a66bb0d5e9b0768c6c23c7e80708165e3620c80e557"
    end
  end

  def install
    bin.install "ztk"
  end

  test do
    (testpath/"t.tcl").write "puts [expr {6 * 7}]\n"
    assert_equal "42", shell_output("#{bin}/ztk #{testpath}/t.tcl").strip
  end
end
