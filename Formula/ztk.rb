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
      sha256 "f0bc3b839f586957575d523a5b94010429ea57ceb8285a48bbc62cafa562062e"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.26/ztk-1.0.0-beta.26-x86_64-macos.tar.gz"
      sha256 "f68aefbac186ba791eaa1e3fac4c014f7a236d9b512ea434771d072a438a3dd5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.26/ztk-1.0.0-beta.26-aarch64-linux-musl.tar.gz"
      sha256 "d16611f3f47da291cd693f31562f82c36d53c12174454b27123a14bdebbb7b65"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.26/ztk-1.0.0-beta.26-x86_64-linux-musl.tar.gz"
      sha256 "578df8d26e9d12f786239498d97f9ed4150bfeab30e65a3a52c97bfb7e16a85e"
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
