# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.13"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.13/ztcl-1.0.0-beta.13-aarch64-macos.tar.gz"
      sha256 "2207f203ff51dabe40d5bd4d6988a628cbb0ae30a5fd96ecd659e4bc6e82c3c6"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.13/ztcl-1.0.0-beta.13-x86_64-macos.tar.gz"
      sha256 "fa78263ed06b99671ecbf954f368dab4aacc7117613e216582a3088afda5f384"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.13/ztcl-1.0.0-beta.13-aarch64-linux-musl.tar.gz"
      sha256 "3a1d22d181dddf6c4f46515920c8afe7220fdb908820c01a6270991bcaddb5e8"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.13/ztcl-1.0.0-beta.13-x86_64-linux-musl.tar.gz"
      sha256 "557689b6bdec26ef9aaddd3c7ba8634014dcf860fbe9df5d378e37ac0ae462c5"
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
