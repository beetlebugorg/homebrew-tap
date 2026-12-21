# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.26"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.26/ztk-1.0.0-beta.26-aarch64-macos.tar.gz"
      sha256 "1249cbf3882c1e69da388cd2bda5ec9c95e827932c38a4ab952c2e3e9ffd49c3"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.26/ztk-1.0.0-beta.26-x86_64-macos.tar.gz"
      sha256 "8712712c50601288fc61ac2ed3f7983faeb5f45ef4b1aecaa6d26adbef8839df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.26/ztk-1.0.0-beta.26-aarch64-linux-musl.tar.gz"
      sha256 "5575947ecf26a4272322dbdcab5c446778bd24d6e9b0a15d60939ac1dff11d3f"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.26/ztk-1.0.0-beta.26-x86_64-linux-musl.tar.gz"
      sha256 "7ce2423229c1cb3993b2c472060bd0081500b15fde2f672b0b894b9c9eae24ac"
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
