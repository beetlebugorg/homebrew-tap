# The ztcl formula. packaging/homebrew/tap.sh in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.4"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.4/ztcl-1.0.0-beta.4-aarch64-macos.tar.gz"
      sha256 "ecb347e290a968253c4514f34c179e898588179ba5fa30b9f230b99950098e0f"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.4/ztcl-1.0.0-beta.4-x86_64-macos.tar.gz"
      sha256 "ce213ab62062bc22f288de51b46dda1c33e1dc9f3711deb3f92787a5c3f35654"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.4/ztcl-1.0.0-beta.4-aarch64-linux-musl.tar.gz"
      sha256 "7da063613f0f7831d7c2f44c168b2fa1c32ba7d5f8b92631bd78f40127d2ec26"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.4/ztcl-1.0.0-beta.4-x86_64-linux-musl.tar.gz"
      sha256 "f16f19b7302cddd05be2e79db93844a7729b7f5762a4b71e7148df11b27b8966"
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
