# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.25"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.25/ztk-1.0.0-beta.25-aarch64-macos.tar.gz"
      sha256 "1b4beb7949102556de79f341706a5e188d5040f89004eb7c8f932d3b7c134f9e"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.25/ztk-1.0.0-beta.25-x86_64-macos.tar.gz"
      sha256 "6608f7eebfff4e8f58ea25633c9ada363ecd1389e06cf46c368f06117f21a09a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.25/ztk-1.0.0-beta.25-aarch64-linux-musl.tar.gz"
      sha256 "d3106ea9c937dd40b94762d5d588037ccec1e378125f5f0c96927889f418b0dc"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.25/ztk-1.0.0-beta.25-x86_64-linux-musl.tar.gz"
      sha256 "ea7055d4e7ab8eb01457c3a86eee0996a199a4638f8f381c613b10adc01bdf77"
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
