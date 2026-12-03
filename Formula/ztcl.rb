# The ztcl formula. packaging/homebrew/tap.sh in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.8"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.8/ztcl-1.0.0-beta.8-aarch64-macos.tar.gz"
      sha256 "ce90f9d5020a1021672a2447bd41f3e04603a7bd6b611d42cc6f83776e7384cb"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.8/ztcl-1.0.0-beta.8-x86_64-macos.tar.gz"
      sha256 "4123294cf411e2780a2ab0f3cd521c70552fa28bf83edd923dcb663f9f919f33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.8/ztcl-1.0.0-beta.8-aarch64-linux-musl.tar.gz"
      sha256 "9e480b53cbf585f46d0329e85cdb0b9f9f0e18c045f91fd8dbe75653c1cba68b"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.8/ztcl-1.0.0-beta.8-x86_64-linux-musl.tar.gz"
      sha256 "09b18d941cb8610edd3cd03081487031b2f3b6a852fde4a76af77749c3bddb63"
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
