# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.15"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.15/ztk-1.0.0-beta.15-aarch64-macos.tar.gz"
      sha256 "c66b9af33e22e77646f88ff13c92af300549aabfcef4f7a260e17edf6521857c"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.15/ztk-1.0.0-beta.15-x86_64-macos.tar.gz"
      sha256 "bc7feb85c84ce717b31c7d81b914c5476338ea503034e2d78480ff6b6b23eb5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.15/ztk-1.0.0-beta.15-aarch64-linux-musl.tar.gz"
      sha256 "37f8b10a7fe25f924e2b280fd9be5069ec8c9a93f29f45df61eb9055aac5f2c3"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.15/ztk-1.0.0-beta.15-x86_64-linux-musl.tar.gz"
      sha256 "76cb7f7e1d62c0da7f89b8a42018ab6a1ae6cc5c994d5faf9d722b38eb2cfef2"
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
