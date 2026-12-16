# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.22"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.22/ztk-1.0.0-beta.22-aarch64-macos.tar.gz"
      sha256 "be0d0f4e4966a1e0944e5c1e3d83904c65170cd5d4cf67116505f16ea25e3985"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.22/ztk-1.0.0-beta.22-x86_64-macos.tar.gz"
      sha256 "3eb352903dc333a99ff22250fb357348ac64d1205d33f4215593624415f14c35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.22/ztk-1.0.0-beta.22-aarch64-linux-musl.tar.gz"
      sha256 "cc46b831ecbe8ce6d6ff90138e910cc0477c30d0609a77223e3718d70d201135"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.22/ztk-1.0.0-beta.22-x86_64-linux-musl.tar.gz"
      sha256 "729385cfda8cd8ffd2437e006855f1d01ab09d51e960e8b475adc188424ecf8c"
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
