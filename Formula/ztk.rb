# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.23"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.23/ztk-1.0.0-beta.23-aarch64-macos.tar.gz"
      sha256 "18a1b958d3b122f10140e3e8d8487b49465a4f4a84979054ce007b6047796dda"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.23/ztk-1.0.0-beta.23-x86_64-macos.tar.gz"
      sha256 "f0666c1fae54bf68d24ea51e51bf3f52e43d545ef5aafafc9f4616036e843d58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.23/ztk-1.0.0-beta.23-aarch64-linux-musl.tar.gz"
      sha256 "d178b63a662c37f24d0956db96e2a08d9564fbd7ccbeec42d94cc5f0c9242f32"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.23/ztk-1.0.0-beta.23-x86_64-linux-musl.tar.gz"
      sha256 "df7ee0e20283df081472b7c882009fc87c8ea7ed186b27684fc73138606fd73f"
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
