# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.26"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.26/ztcl-1.0.0-beta.26-aarch64-macos.tar.gz"
      sha256 "244877cc5d18c956e5b8f0e1e5794ef5d6ce3313b83670cd6d492ec94a486ac7"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.26/ztcl-1.0.0-beta.26-x86_64-macos.tar.gz"
      sha256 "982872011cae65c59f626e243f19af19a0fc700b9596acb298ebbdd30f76875f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.26/ztcl-1.0.0-beta.26-aarch64-linux-musl.tar.gz"
      sha256 "7c460b2f2e36a6a39826c3a2b51f332cb3fd5619a106ce9285276ef562487465"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.26/ztcl-1.0.0-beta.26-x86_64-linux-musl.tar.gz"
      sha256 "39b7259d6e28a48807204946e266f67c6d2f02e6b6acb5b4b0728dc4ce711a58"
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
