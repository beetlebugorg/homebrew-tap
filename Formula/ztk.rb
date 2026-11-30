# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.5"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.5/ztk-1.0.0-beta.5-aarch64-macos.tar.gz"
      sha256 "859cae51fd46302bc29b9db78e90c03839d696f151d8f28a716d98fef2e8e384"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.5/ztk-1.0.0-beta.5-x86_64-macos.tar.gz"
      sha256 "5d14ba7966b1c6a8900ed65368977725dde3840aa8492b0f20824e4cb14d5f83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.5/ztk-1.0.0-beta.5-aarch64-linux-musl.tar.gz"
      sha256 "9a2f5a04cdc3045b4b4da24ae77246da12f3c6464c249e0d47b6aab6dc611279"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.5/ztk-1.0.0-beta.5-x86_64-linux-musl.tar.gz"
      sha256 "c16474df56f1f5a892880706e037d795dd722cd98afecc5f0fa4b21e07318b38"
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
