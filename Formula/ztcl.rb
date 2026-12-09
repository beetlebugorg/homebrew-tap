# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.16"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.16/ztcl-1.0.0-beta.16-aarch64-macos.tar.gz"
      sha256 "6008105ca15e94399699bb7a47ae25767c57b2ff4ca4fb176feca84fde3c3608"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.16/ztcl-1.0.0-beta.16-x86_64-macos.tar.gz"
      sha256 "aa51ee1dde8857dce7e952718f013b12b5a45f80ce8d3bff9dbd1cbe4e5e660a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.16/ztcl-1.0.0-beta.16-aarch64-linux-musl.tar.gz"
      sha256 "18f8a82e49fe7eec53a80376aa1254bf60e1a7a278a9d16aa18589dc6a56e1d1"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.16/ztcl-1.0.0-beta.16-x86_64-linux-musl.tar.gz"
      sha256 "3b7f01786218c4e8ca2e01797ef4fb3408bae74bebcf40eab09527a314c89d75"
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
