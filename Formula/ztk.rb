# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.19"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.19/ztk-1.0.0-beta.19-aarch64-macos.tar.gz"
      sha256 "9cd634e156dbaf0729485f654fb4ca18cb8294ef7e9130857716cbc0a9b2ea10"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.19/ztk-1.0.0-beta.19-x86_64-macos.tar.gz"
      sha256 "cf8cbb89a6e7d19480b9998d53c96c7cd7adb8d57d43aebb1995c79d559c3bc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.19/ztk-1.0.0-beta.19-aarch64-linux-musl.tar.gz"
      sha256 "2ddcb1f4aa4dda5c8b788ea0a30cc55dd00176769c764cc9c64419ab8d3d9138"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.19/ztk-1.0.0-beta.19-x86_64-linux-musl.tar.gz"
      sha256 "1fb93d700ea0c9008aecd393ab77258cdeed635e6a82a5daaf961f9cd1f3ad3e"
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
