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
      sha256 "1d8b807c40260e1206145df0bea22ec9b6fe475020f31e5dbeb7582942d2abdc"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.13/ztk-1.0.0-beta.13-x86_64-macos.tar.gz"
      sha256 "9bb75318f6438d419e69b8bc617394b5062338f0048639b290c83e91ebe18c8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.13/ztk-1.0.0-beta.13-aarch64-linux-musl.tar.gz"
      sha256 "1bf548c6786118a38bdeb1e3f08fd242134454cab8a9e48b4f1c28ab1a202670"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.13/ztk-1.0.0-beta.13-x86_64-linux-musl.tar.gz"
      sha256 "f6e2a10b34d86cfcfc3fed78bb77616182f51f4bf9b7fb383a5b90ef8511db0d"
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
