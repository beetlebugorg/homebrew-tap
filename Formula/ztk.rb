# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.14"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.14/ztk-1.0.0-beta.14-aarch64-macos.tar.gz"
      sha256 "87cbd4ebae572938a0fd7b6da0ebe62354570ceba9f742682fd50422489f66ab"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.14/ztk-1.0.0-beta.14-x86_64-macos.tar.gz"
      sha256 "9c7aa28eb98576d87cbb0d22ba4bef271df94e210423754582a1249c9e53c2e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.14/ztk-1.0.0-beta.14-aarch64-linux-musl.tar.gz"
      sha256 "39d3ff15a6755ed362cebe4073ccb28bd04f450a6dcd93833117b31a64c8cf53"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.14/ztk-1.0.0-beta.14-x86_64-linux-musl.tar.gz"
      sha256 "e2014397fbac9927e4ae91e557c827f9f29a8470ee8648dd49fe26e5ef5e186a"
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
