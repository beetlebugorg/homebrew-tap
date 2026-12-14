# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.20"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.20/ztk-1.0.0-beta.20-aarch64-macos.tar.gz"
      sha256 "4fdb3ccd494270431aea26e0d77f8638d76442e1639d92989bc15327a61614ea"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.20/ztk-1.0.0-beta.20-x86_64-macos.tar.gz"
      sha256 "e04cc3eb7f6aafec48a736c7cd45ed32b0fbd924547a2306b88082e491e38266"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.20/ztk-1.0.0-beta.20-aarch64-linux-musl.tar.gz"
      sha256 "a8ecf364d07a9e218bd99c577691d9e31ef53d122c50b49414c17ffde9d3d369"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.20/ztk-1.0.0-beta.20-x86_64-linux-musl.tar.gz"
      sha256 "4a71f776a2357527750692a191752aa02d7c339e57d8101899fa55c2422cb8d8"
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
