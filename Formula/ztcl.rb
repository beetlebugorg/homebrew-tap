# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.17"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.17/ztcl-1.0.0-beta.17-aarch64-macos.tar.gz"
      sha256 "a849508f8cb830670d879a97055ddfc91311fe5cd1a082495f1dbdbca8b53e25"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.17/ztcl-1.0.0-beta.17-x86_64-macos.tar.gz"
      sha256 "c1b4a2303575bda21dccb690c8a4bafeff2caefe1910516cab713f3ed28ddb6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.17/ztcl-1.0.0-beta.17-aarch64-linux-musl.tar.gz"
      sha256 "b301b1ae3f01db8a5e1b6f2d2871d4d2d4b686f617d364617848420e671b64b7"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.17/ztcl-1.0.0-beta.17-x86_64-linux-musl.tar.gz"
      sha256 "ed451d6455da9a8b7fb77f590efc66832ec65b5f567bc54dad31a89ae25426b0"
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
