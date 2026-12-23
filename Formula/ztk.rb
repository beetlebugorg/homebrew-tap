# The ztk formula. scripts/write-formula.sh in this tap writes this file
# for each release, from templates/ztk.rb.in.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.28"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.28/ztk-1.0.0-beta.28-aarch64-macos.tar.gz"
      sha256 "58ad0c3dc6e2e09757baa927d90862899f43945e6e4cc8ca05f26c1d02284dd4"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.28/ztk-1.0.0-beta.28-x86_64-macos.tar.gz"
      sha256 "b9a739621d8f625d1e53d071692ce24a5302d658739ae6cecc62eeb025ed5b89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.28/ztk-1.0.0-beta.28-aarch64-linux-musl.tar.gz"
      sha256 "d5317084e0f48617524c095b3a52e402f3c2bef6c4deef6163b3a515911a1790"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.28/ztk-1.0.0-beta.28-x86_64-linux-musl.tar.gz"
      sha256 "35dcafbdb198bcb274f38118055d13f2e162963e36a52076b75e2cb6fe7774ca"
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
