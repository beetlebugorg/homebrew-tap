# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.27"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.27/ztcl-1.0.0-beta.27-aarch64-macos.tar.gz"
      sha256 "7b6a0359a2b3de575939cd2c428aab449b1c5133f8f78c32faa1cfd0dc8c74a1"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.27/ztcl-1.0.0-beta.27-x86_64-macos.tar.gz"
      sha256 "f2542fe14130296c9b46da15992746effd3e636c0d0e12937986422748569e55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.27/ztcl-1.0.0-beta.27-aarch64-linux-musl.tar.gz"
      sha256 "59172e1651f5b9b27c6ffc61187ce0a04f32a30c0bcb9ac74f244295d36d2922"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.27/ztcl-1.0.0-beta.27-x86_64-linux-musl.tar.gz"
      sha256 "a2c9949724406fedeadc0ce6450df0dad28f8868666c1de667b140b03bfce6cb"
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
