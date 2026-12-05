# The ztcl formula. packaging/homebrew/tap.sh in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.10"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.10/ztcl-1.0.0-beta.10-aarch64-macos.tar.gz"
      sha256 "1127a2d7045fe7a27b666abac38150e5600467e3e23247973f4787f40ae0921e"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.10/ztcl-1.0.0-beta.10-x86_64-macos.tar.gz"
      sha256 "fe0eda317e5e499874119a82d254615bde312a59459421909ca5b09b29da684f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.10/ztcl-1.0.0-beta.10-aarch64-linux-musl.tar.gz"
      sha256 "d3184cce92cd251053a6b4bcfcc5515b1b14404642ae8df11dc5022c7fde6466"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.10/ztcl-1.0.0-beta.10-x86_64-linux-musl.tar.gz"
      sha256 "cf692334dff4fe4f7fb6d87570c6d3a768e937c8a34a87e35b9113eed30436e0"
    end
  end

  def install
    bin.install "ztcl"
    # The runtime of ztcl compile --wasm: the runner reads ../lib.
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
