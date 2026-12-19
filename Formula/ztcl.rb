# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.25"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.25/ztcl-1.0.0-beta.25-aarch64-macos.tar.gz"
      sha256 "998568f74a2c35da636674f5363ee5b7f357f727d306946b050f01bbd0b45a49"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.25/ztcl-1.0.0-beta.25-x86_64-macos.tar.gz"
      sha256 "72a0295aa1854261ec054b3a4a09dc23e1fa69f2a373a7d6225ebca4e54528bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.25/ztcl-1.0.0-beta.25-aarch64-linux-musl.tar.gz"
      sha256 "1fe42c75528841c53607162b163faabc98d01611518132af914737b1fc2495a4"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.25/ztcl-1.0.0-beta.25-x86_64-linux-musl.tar.gz"
      sha256 "0270273899fa969453b080489e3846ebf58ee617290be7925c15761e5037a3f8"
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
