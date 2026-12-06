# The ztcl formula. packaging/homebrew/tap.sh in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.11"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.11/ztcl-1.0.0-beta.11-aarch64-macos.tar.gz"
      sha256 "4f3872fac92df54399e62b59b4e81bb05ab066d11dbf1787a969e08017e546eb"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.11/ztcl-1.0.0-beta.11-x86_64-macos.tar.gz"
      sha256 "e3869e165e87ea2c060dc986e295332cb032f32c18a79937e6df93da8a974b8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.11/ztcl-1.0.0-beta.11-aarch64-linux-musl.tar.gz"
      sha256 "0606ddd4c9d080873e7932ef07a204bfd28536c9a023b8a6cbb0e5b62c1b6cfe"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.11/ztcl-1.0.0-beta.11-x86_64-linux-musl.tar.gz"
      sha256 "876c6c22a85e56e15dbfa35eaa54cef3d712c0cdcbb73a761b7a7ebeb8546941"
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
