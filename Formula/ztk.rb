# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.8"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.8/ztk-1.0.0-beta.8-aarch64-macos.tar.gz"
      sha256 "08708402158eb5aa99bbbc1b529bca02e2c821ca34194895617e9f152c5a94cd"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.8/ztk-1.0.0-beta.8-x86_64-macos.tar.gz"
      sha256 "38b374104eb0117e13b7bd6331eddec62c88771d56663e6d544537202348fdda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.8/ztk-1.0.0-beta.8-aarch64-linux-musl.tar.gz"
      sha256 "771880c58f3c0b37997d3474404b53e80be03c089f4c9c24f94b7dc5434f6364"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.8/ztk-1.0.0-beta.8-x86_64-linux-musl.tar.gz"
      sha256 "dbc856eda7ab1e2842a5abbadff92ead48a0944664d17274c3393b3c4bbb7b81"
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
