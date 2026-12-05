# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.10"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.10/ztk-1.0.0-beta.10-aarch64-macos.tar.gz"
      sha256 "58ba32f30d598a37e38f1f363cf766ace30632d0fe2f6a76e62ca188a90dad49"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.10/ztk-1.0.0-beta.10-x86_64-macos.tar.gz"
      sha256 "fdb2a8b3cb3bd31601489b1b517508694e826a0d040e9070f219e532db229d7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.10/ztk-1.0.0-beta.10-aarch64-linux-musl.tar.gz"
      sha256 "639eb738e77b6695893cd710eab3c50f36df7f7b637c282559c9a2163323a732"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.10/ztk-1.0.0-beta.10-x86_64-linux-musl.tar.gz"
      sha256 "06922bae1805ea0e0b83c4f1298436d19f2c96b4a366234f9221a0c0b7accebb"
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
