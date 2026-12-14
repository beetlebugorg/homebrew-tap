# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.20"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.20/ztcl-1.0.0-beta.20-aarch64-macos.tar.gz"
      sha256 "e5c0cc909bef4f1eb3829da7179453d77cb9a67475f8b3d4c28109316627050c"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.20/ztcl-1.0.0-beta.20-x86_64-macos.tar.gz"
      sha256 "f0659da0c4b5e0c10de9a1a2edebbb31fe168767d01bada7468b98f05d0adf5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.20/ztcl-1.0.0-beta.20-aarch64-linux-musl.tar.gz"
      sha256 "ed56f12e20ae4085fb381d36f2989c773ae8a55ef43e51f959d49ce16e85b208"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.20/ztcl-1.0.0-beta.20-x86_64-linux-musl.tar.gz"
      sha256 "388ed550ebab41a58ea82efc384ba1a6f04012007caea9eaf3546ae67affb5bd"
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
