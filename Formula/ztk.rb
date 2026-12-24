# The ztk formula. scripts/write-formula.sh in this tap writes this file
# for each release, from templates/ztk.rb.in.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.29"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.29/ztk-1.0.0-beta.29-aarch64-macos.tar.gz"
      sha256 "be0a5046f5b3474f01f194d60c5120f0e5883ec92090ca87a5d951e02d9b3a4c"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.29/ztk-1.0.0-beta.29-x86_64-macos.tar.gz"
      sha256 "737626fb5bf881c3298cefe0a0184d791af1e721179e12065e8f26c650e9a465"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.29/ztk-1.0.0-beta.29-aarch64-linux-musl.tar.gz"
      sha256 "a1c5f8d65bed92d656c53a6e414af6bb5be008b3af99a9a00cfe000e446b0b2c"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.29/ztk-1.0.0-beta.29-x86_64-linux-musl.tar.gz"
      sha256 "04aecbfa5e1cd829579790bf4c2d18a618cd5730a94daa6f621d224eb700c9e5"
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
