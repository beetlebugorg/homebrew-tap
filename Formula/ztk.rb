# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.16"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.16/ztk-1.0.0-beta.16-aarch64-macos.tar.gz"
      sha256 "0336b693a2d423e5b56841215cbef120455161f072920aaa29a4d1043f393428"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.16/ztk-1.0.0-beta.16-x86_64-macos.tar.gz"
      sha256 "36d61d9204622b908094ff2c64a3c52a0a2e400d79cdacbae2309375d46abbdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.16/ztk-1.0.0-beta.16-aarch64-linux-musl.tar.gz"
      sha256 "19b23f573d31a633ac0f9b0fc4fced4d49f05af61d535e5edaeeee23fa9164bc"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.16/ztk-1.0.0-beta.16-x86_64-linux-musl.tar.gz"
      sha256 "e05fd627927a01ef94c9a6213b61d922b821f2caf8b5c36bb5b96e7cd04a2c2d"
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
