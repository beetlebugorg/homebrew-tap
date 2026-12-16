# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.22"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.22/ztcl-1.0.0-beta.22-aarch64-macos.tar.gz"
      sha256 "be531d844f8a0b2dae882bfc72eadff17fe3266ec9277e49ed8bd3cd19621e3d"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.22/ztcl-1.0.0-beta.22-x86_64-macos.tar.gz"
      sha256 "7b4484784c0f087bdbacd8ac9b068999894a7825c1177f43a5ff36447627f126"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.22/ztcl-1.0.0-beta.22-aarch64-linux-musl.tar.gz"
      sha256 "1e9e062b0dabe6b1c0f578542ac674171bddaa18fdc3582be6ad96a689e40632"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.22/ztcl-1.0.0-beta.22-x86_64-linux-musl.tar.gz"
      sha256 "dd02f96b53497634037f0086f3a495eb82993d6541bde27a5e6e3acbc72130d5"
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
