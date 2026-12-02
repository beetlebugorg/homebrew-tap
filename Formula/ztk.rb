# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.7"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.7/ztk-1.0.0-beta.7-aarch64-macos.tar.gz"
      sha256 "925390a1c634d2eb639c46895268fa51477a7ec241f9bc8a1f878eac18c85f77"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.7/ztk-1.0.0-beta.7-x86_64-macos.tar.gz"
      sha256 "60ee223258f263225b99d9a164536cfc6676bea087080ed23e1955d9af1c9c71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.7/ztk-1.0.0-beta.7-aarch64-linux-musl.tar.gz"
      sha256 "cfb780f19636dc23ef3c652961654125b84061aeec51abc9f633c673039fe621"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.7/ztk-1.0.0-beta.7-x86_64-linux-musl.tar.gz"
      sha256 "73b079ac937b4bc9e9d644f2cbb84bf167f0ecc98f103b60f0bc66e92b32763b"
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
