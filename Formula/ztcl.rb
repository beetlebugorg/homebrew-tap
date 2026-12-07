# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.13"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.13/ztcl-1.0.0-beta.13-aarch64-macos.tar.gz"
      sha256 "ac5a1eef640909fe74deb9f043043c47c2fca34b7a494d27d4ca3af1bd1b0c7c"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.13/ztcl-1.0.0-beta.13-x86_64-macos.tar.gz"
      sha256 "bc8abf25ce6f87767d0f3ad7edd4b6b975cf512332e48482a320eadf16c00254"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.13/ztcl-1.0.0-beta.13-aarch64-linux-musl.tar.gz"
      sha256 "a6d331defe7eebd9b15d260540ecb710bff7f3dd70327d994c8495ccd100594a"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.13/ztcl-1.0.0-beta.13-x86_64-linux-musl.tar.gz"
      sha256 "b199ab8361430bbc1f7a5b59bf706a33db590ef21e96f0396223372f18acfc7a"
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
