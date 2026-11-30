# The ztcl formula. packaging/homebrew/tap.sh in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.5"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.5/ztcl-1.0.0-beta.5-aarch64-macos.tar.gz"
      sha256 "9426cc8fcbc4c51f83127acee5219fdf10760fc98254f85e32ecad6ee73b292c"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.5/ztcl-1.0.0-beta.5-x86_64-macos.tar.gz"
      sha256 "3e0aea0d6cf91aba2681d9fe1af09454fcb8b4285081f410ca2a8b073ff5a806"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.5/ztcl-1.0.0-beta.5-aarch64-linux-musl.tar.gz"
      sha256 "35110864e070f6731d053dde970dd6258585b470ec09535caed4b8b9bcd566cf"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.5/ztcl-1.0.0-beta.5-x86_64-linux-musl.tar.gz"
      sha256 "a5fd88dcf62ee3c7e499092b005fbc6fdadf1a1db98709e53eb8d28b80c22812"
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
