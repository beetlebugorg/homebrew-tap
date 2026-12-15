# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.21"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.21/ztcl-1.0.0-beta.21-aarch64-macos.tar.gz"
      sha256 "95a84933e538eb6030222cd2445efe434c418bb9f72e899fec192e0c639bbaa2"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.21/ztcl-1.0.0-beta.21-x86_64-macos.tar.gz"
      sha256 "5eef664a351f1715f4ab65a8db3c50cfaee835482b454e7e5b8e8a07efeb80fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.21/ztcl-1.0.0-beta.21-aarch64-linux-musl.tar.gz"
      sha256 "32d66c643c9f016d79c732809d1caa0a778a611d08a1f5deb3727bc5d7201234"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.21/ztcl-1.0.0-beta.21-x86_64-linux-musl.tar.gz"
      sha256 "aabb36f104b1147b3e8dd57b654db594f0753a4c5dd59a26ff95a39d2ccb8f6a"
    end
  end

  def install
    bin.install "ztcl"
    # The runtime of ztcl compile --wasm: the `ztcl` program reads ../lib.
    lib.install "ztcl-aot.wasm"
  end

  test do
    (testpath/"t.tcl").write "puts [expr {6 * 7}]\n"
    assert_equal "42", shell_output("#{bin}/ztcl #{testpath}/t.tcl").strip
    (testpath/"add.tcl").write "proc add {a b} { expr {$a + $b} }\n"
    system bin/"ztcl", "compile", "--wasm", "-o", testpath/"add.wasm", testpath/"add.tcl"
    assert_path_exists testpath/"add.wasm"
  end
end
