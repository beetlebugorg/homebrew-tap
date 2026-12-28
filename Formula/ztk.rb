# The ztk formula. scripts/write-formula.sh in this tap writes this file
# for each release, from templates/ztk.rb.in.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.30"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.30/ztk-1.0.0-beta.30-aarch64-macos.tar.gz"
      sha256 "247413aaccabc25408b1ee8279f6e9e28f3515354ff26aef8229ef51b9743843"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.30/ztk-1.0.0-beta.30-x86_64-macos.tar.gz"
      sha256 "984652c5b6cf32891d3112eed5e70046bb44e6dd284302c4001b1b18fae19580"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.30/ztk-1.0.0-beta.30-aarch64-linux-musl.tar.gz"
      sha256 "d3bce84b509214cf63f1ef77fb09c68a4f38b5c4f38ff718feb9ec15c3ccef37"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.30/ztk-1.0.0-beta.30-x86_64-linux-musl.tar.gz"
      sha256 "5d417877f749270372bd7d0e0dc17ca42e5fb3ccd0b36ec8dc1e478b2b40ef53"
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
