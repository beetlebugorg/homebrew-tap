# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.17"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.17/ztk-1.0.0-beta.17-aarch64-macos.tar.gz"
      sha256 "cfb30d7903e7f9c2031741d93c8af3aab71665942c43605e3a019266e8b5e9e4"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.17/ztk-1.0.0-beta.17-x86_64-macos.tar.gz"
      sha256 "6ed4502bed91ac7e6f22b2b15e2b662d063259cba7c92768480d652dbab9ec9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.17/ztk-1.0.0-beta.17-aarch64-linux-musl.tar.gz"
      sha256 "9da8f49b687cfde98698629f82ba7d0e1c841f2abbd5741d85fec96facb4e985"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.17/ztk-1.0.0-beta.17-x86_64-linux-musl.tar.gz"
      sha256 "4de167b09c7b2b15c20840ff480f53990064eb51bbf76c659da8067489d45ded"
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
