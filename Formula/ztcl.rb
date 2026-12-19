# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.23"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.23/ztcl-1.0.0-beta.23-aarch64-macos.tar.gz"
      sha256 "1edda11db87ee8c8c18f28eb58170fde0c2f1d2ee6d446206253ac135cc0a804"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.23/ztcl-1.0.0-beta.23-x86_64-macos.tar.gz"
      sha256 "ebebb64db49a86227b1e310b70f215b7694ba779f153f75af456b30af8c3b58e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.23/ztcl-1.0.0-beta.23-aarch64-linux-musl.tar.gz"
      sha256 "3890540f4f4186a79c1cb4e9d3a385541f4f88cba9c79d2833e3e3679ec31290"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.23/ztcl-1.0.0-beta.23-x86_64-linux-musl.tar.gz"
      sha256 "be6a627635b1356f250d69fa56a02c7d13475be3b7d1f1d0a02d191827a99139"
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
