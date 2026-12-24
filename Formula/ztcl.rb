# The ztcl formula. scripts/write-formula.sh in this tap writes this file
# for each release, from templates/ztcl.rb.in.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.29"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.29/ztcl-1.0.0-beta.29-aarch64-macos.tar.gz"
      sha256 "c8be85c9491bb157da09d571293492422fcf7131c0261079425b075d51182a01"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.29/ztcl-1.0.0-beta.29-x86_64-macos.tar.gz"
      sha256 "5435d11e5616bd60eb44f003ff97cfa8a78cae3f1ec89c205510c4e4b6d004a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.29/ztcl-1.0.0-beta.29-aarch64-linux-musl.tar.gz"
      sha256 "f26395369858936b752cd053e15ed7d0972a59711bbd70d281ffac4ea55b08b3"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.29/ztcl-1.0.0-beta.29-x86_64-linux-musl.tar.gz"
      sha256 "e7b42bcb308fb3499bd79164c3f3a011cee84cc8cfeb9c11e674dc27928bcba5"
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
