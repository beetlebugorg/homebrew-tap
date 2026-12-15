# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.21"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.21/ztk-1.0.0-beta.21-aarch64-macos.tar.gz"
      sha256 "a2a63a32f8639099814095c14b764c01c234b904f51fd431803454ec6b0a2279"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.21/ztk-1.0.0-beta.21-x86_64-macos.tar.gz"
      sha256 "c89598de4b1e9ac05f953278ebac279f4a0057c7557ed4e0a2a913db818db9fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.21/ztk-1.0.0-beta.21-aarch64-linux-musl.tar.gz"
      sha256 "06a91ade9c3835c91d2c7be9a7a477ac4c7c2c85060e2ae4d95f0bde8d8d5233"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.21/ztk-1.0.0-beta.21-x86_64-linux-musl.tar.gz"
      sha256 "e3b3816e8e768426fefa11317991d7df0f5269a22230d5baf4725568fcb5c148"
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
