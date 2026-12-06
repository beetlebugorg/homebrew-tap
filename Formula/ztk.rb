# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.11"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.11/ztk-1.0.0-beta.11-aarch64-macos.tar.gz"
      sha256 "729c1e32c90a6d8863fd48a0d6f1aa0f79fb7968679ced0ac4192a1da7ebbd1c"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.11/ztk-1.0.0-beta.11-x86_64-macos.tar.gz"
      sha256 "102a092fa55977dd39a5e9fb98ad45891c5f0914adf61b6636c2459ed865f5c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.11/ztk-1.0.0-beta.11-aarch64-linux-musl.tar.gz"
      sha256 "51486e0571428f8811f8ed19d9b1aa566df3b73c2418a1e3e990554d98d3c088"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.11/ztk-1.0.0-beta.11-x86_64-linux-musl.tar.gz"
      sha256 "128070cb4d66110a614c1b8cca6cc11f23f91bfc7f8080ec4dba4a49059a81a8"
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
