# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.12"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.12/ztk-1.0.0-beta.12-aarch64-macos.tar.gz"
      sha256 "83ff49df07537e4f7e2b56fcafba689f25bba3a053eb5faecb978da3f5bd342a"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.12/ztk-1.0.0-beta.12-x86_64-macos.tar.gz"
      sha256 "538a2960f1e8886084541e4c552ab357dc0a23bd80dbb1b496af60d0ea84b48d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.12/ztk-1.0.0-beta.12-aarch64-linux-musl.tar.gz"
      sha256 "806f4e53e2c3294c4d553e3254846089084564214263cc1424d1766d5fd997cd"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.12/ztk-1.0.0-beta.12-x86_64-linux-musl.tar.gz"
      sha256 "ce55a98bdb226c38546150cf2fb06d8963020cbc346b4b6abd5d00959fdd522c"
    end
  end

  def install
    bin.install "ztk"
    # The web build, for `ztk bundle --target web` with no --runner.
    pkgshare.install "web" if File.directory?("web")
  end

  test do
    (testpath/"t.tcl").write "puts [expr {6 * 7}]\n"
    assert_equal "42", shell_output("#{bin}/ztk #{testpath}/t.tcl").strip
  end
end
