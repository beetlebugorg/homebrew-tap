# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.13"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.13/ztk-1.0.0-beta.13-aarch64-macos.tar.gz"
      sha256 "ce43e0f065a3817734924df3020be8950f3b6cd95849efff9fb537c60a9d05f4"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.13/ztk-1.0.0-beta.13-x86_64-macos.tar.gz"
      sha256 "31766bf5caea0ff17e70e30ade86f35a7c5ed5e83d790e397f788a8067c7925d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.13/ztk-1.0.0-beta.13-aarch64-linux-musl.tar.gz"
      sha256 "0275e4e5bba7bd33333f3d02d69b61cb90e64a1e41a7e320bcef6c96ccda3658"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.13/ztk-1.0.0-beta.13-x86_64-linux-musl.tar.gz"
      sha256 "27a126e520361790f343696eb930db5491c50d9f517ec58e60d29f86469c97f0"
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
