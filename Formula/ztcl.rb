# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.18"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.18/ztcl-1.0.0-beta.18-aarch64-macos.tar.gz"
      sha256 "93c93a23e308a53f4f767b19e3a650f0c06eeda32531ab07628a44c8020998ab"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.18/ztcl-1.0.0-beta.18-x86_64-macos.tar.gz"
      sha256 "ad2e479f7adc5b4c6ad531714c49cc7d79e9bff0db14cb232a074f7aa51d0256"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.18/ztcl-1.0.0-beta.18-aarch64-linux-musl.tar.gz"
      sha256 "e86530394728d67d46dacd8377cede5ddd571f86927c06ed50922642f7852a55"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.18/ztcl-1.0.0-beta.18-x86_64-linux-musl.tar.gz"
      sha256 "f5c964c510f13a5f4e5cc12b9d60adc43836c36521b698ae063940c39c279c3d"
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
