# The ztk formula. packaging/homebrew/tap.sh in the ztk repository
# writes this file for each release.
class Ztk < Formula
  desc "GUI toolkit AI can see: Tk rebuilt in Zig"
  homepage "https://beetlebug.org/ztk/"
  version "1.0.0-beta.19"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.19/ztk-1.0.0-beta.19-aarch64-macos.tar.gz"
      sha256 "31e63d72b9cba431cb13a746a7c17b732d0eead054d258f17755240cc4ed33bb"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.19/ztk-1.0.0-beta.19-x86_64-macos.tar.gz"
      sha256 "53655009fcdcebc51bd3a6b19ae6d3c771b91e35f122eed4c4fced16cc974192"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.19/ztk-1.0.0-beta.19-aarch64-linux-musl.tar.gz"
      sha256 "2ed4eb0c181aa9f66746eb3e1a90d2864510d11d3b933ca7d4983a1b3e7b46d2"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztk/releases/download/v1.0.0-beta.19/ztk-1.0.0-beta.19-x86_64-linux-musl.tar.gz"
      sha256 "2cbb5dc2b53163a93eb8c11c3e2ce5a2b5f80a01e47f217b99ee1daef025f1be"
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
