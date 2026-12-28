# The ztcl formula. scripts/write-formula.sh in this tap writes this file
# for each release, from templates/ztcl.rb.in.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.30"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.30/ztcl-1.0.0-beta.30-aarch64-macos.tar.gz"
      sha256 "259a40b9a07449c65214e45e755fdac49a84c37ba6f895ac5b9dbf8b96ffb852"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.30/ztcl-1.0.0-beta.30-x86_64-macos.tar.gz"
      sha256 "26ec382def038f8cee1d992befaec72aaf7a0b22ef872fe7ac8f26eb5a86257f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.30/ztcl-1.0.0-beta.30-aarch64-linux-musl.tar.gz"
      sha256 "d229f08d675115f278fd24dce88673b5eee18a34df906123d69e112962a627b8"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.30/ztcl-1.0.0-beta.30-x86_64-linux-musl.tar.gz"
      sha256 "8e3863b04a6701ed11f38bc0ce0f0f94a61c574c01e115ab0db9af630783eed5"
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
