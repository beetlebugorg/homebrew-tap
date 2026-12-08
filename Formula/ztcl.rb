# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.14"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.14/ztcl-1.0.0-beta.14-aarch64-macos.tar.gz"
      sha256 "8988d3df42af2124432d0afebd7b0dd27f274cf9c4b716f656adcc31ffe99605"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.14/ztcl-1.0.0-beta.14-x86_64-macos.tar.gz"
      sha256 "ca863de04daf7c74597bdde90aa89c106be5e50e85797ec045fb70f2ddc475cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.14/ztcl-1.0.0-beta.14-aarch64-linux-musl.tar.gz"
      sha256 "836662bfaf6f0613a45513b7bbe88edb4fdfaf34eb5065150d2994487ea49700"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.14/ztcl-1.0.0-beta.14-x86_64-linux-musl.tar.gz"
      sha256 "91d43e9b5d6d280a08fb4ff83402aabec543ff60886b718b5e5c2f343fc555dd"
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
