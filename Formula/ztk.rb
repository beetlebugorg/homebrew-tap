# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.6"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.6/ztk-1.0.0-beta.6-aarch64-macos.tar.gz"
      sha256 "347fe159012236ac9cd69ee4ce6d3f452261af3072e7a82dbd1a1d95136c8eb6"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.6/ztk-1.0.0-beta.6-x86_64-macos.tar.gz"
      sha256 "c9eaf50258c66faba2ed377196276f81033dd5606e15a3792eb1850734b4ac12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.6/ztk-1.0.0-beta.6-aarch64-linux-musl.tar.gz"
      sha256 "315636db24a98feeadc49a09ddc3132d731acffedf2ac672e1be5527801dbf6e"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.6/ztk-1.0.0-beta.6-x86_64-linux-musl.tar.gz"
      sha256 "304285bf64d3711333cd547c09d4ef7250a79f8d31b2de98f846a034252e6635"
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
