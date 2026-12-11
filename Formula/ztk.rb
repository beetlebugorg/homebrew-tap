# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.18"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.18/ztk-1.0.0-beta.18-aarch64-macos.tar.gz"
      sha256 "6d1d2e0d698a3ccbffa64cacab0aae88baf91187e745ce5c4ed47073ce55f08a"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.18/ztk-1.0.0-beta.18-x86_64-macos.tar.gz"
      sha256 "dc57f9ac3960baac966add5af46c38e6cb1f7413ee581a5e8edf877317235033"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.18/ztk-1.0.0-beta.18-aarch64-linux-musl.tar.gz"
      sha256 "173175c25f1ead4c87d3d874254e83a89b9971da55880cb0d49c1f241ab1043b"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.18/ztk-1.0.0-beta.18-x86_64-linux-musl.tar.gz"
      sha256 "476a4c2723d4d9d5c18b47447b9b00e41d6bdae624426187132eb05676b9999e"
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
