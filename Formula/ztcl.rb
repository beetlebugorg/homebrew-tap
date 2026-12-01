# The ztcl formula. packaging/homebrew/tap.sh in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.6"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.6/ztcl-1.0.0-beta.6-aarch64-macos.tar.gz"
      sha256 "38e69ead2a10dee957c5f129b0b390a24e3eda9598e2542a1f61ef142b8377b4"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.6/ztcl-1.0.0-beta.6-x86_64-macos.tar.gz"
      sha256 "4223e334a9a97c9838ceb8e0e8c277589aa063b8aa2b14d3811daca63e74737e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.6/ztcl-1.0.0-beta.6-aarch64-linux-musl.tar.gz"
      sha256 "6c6960b1f50082e683cd992fd9e8ff808ff80ef55c6bd6d4e133a32d96cac8f5"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.6/ztcl-1.0.0-beta.6-x86_64-linux-musl.tar.gz"
      sha256 "bad70dde667047677bbfac6c280dce54f0f278879583eadf4e2450f59f1c8deb"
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
