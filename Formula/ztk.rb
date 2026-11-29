# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.4"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.4/ztk-1.0.0-beta.4-aarch64-macos.tar.gz"
      sha256 "a503ca5f3fa0c319366512e478898ed266eceeab128dcbed79a3337f1b2b748a"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.4/ztk-1.0.0-beta.4-x86_64-macos.tar.gz"
      sha256 "05124a5ad675a96b9d6da06670430ba87eedeb12554e833ec2aceacd7654cbfc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.4/ztk-1.0.0-beta.4-aarch64-linux-musl.tar.gz"
      sha256 "657123dc57df057865f2894971d613d0064e04b946043f56621e8919e282fd69"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.4/ztk-1.0.0-beta.4-x86_64-linux-musl.tar.gz"
      sha256 "9fd31d29ca707f020a6a8ed868e35818ac369852ae0d07f963080b872aba9f40"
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
