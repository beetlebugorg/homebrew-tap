# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.19"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.19/ztcl-1.0.0-beta.19-aarch64-macos.tar.gz"
      sha256 "b73d02a02c283d6a40d7de2054d6f65513e666919984844a54c4453a7fefa651"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.19/ztcl-1.0.0-beta.19-x86_64-macos.tar.gz"
      sha256 "545ce786dc5eaaf948897a71b37b3e4aa7c3710aac56ca57f9714377acde69a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.19/ztcl-1.0.0-beta.19-aarch64-linux-musl.tar.gz"
      sha256 "84ab0999daff581fdbf2246858c166b0ddb4e4843a5b37e3a00205700e32d352"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.19/ztcl-1.0.0-beta.19-x86_64-linux-musl.tar.gz"
      sha256 "b5618c28a1ee970d341c267585928b7f746276bd440ddfd2fca38a494a78ba1a"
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
