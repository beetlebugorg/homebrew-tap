# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.12"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.12/ztcl-1.0.0-beta.12-aarch64-macos.tar.gz"
      sha256 "06f1f1e05a92111a1146fdf2ac492fa275409e5ce7b181f317a7922bf8362c4f"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.12/ztcl-1.0.0-beta.12-x86_64-macos.tar.gz"
      sha256 "584b7d1c40ee8e29d21f4f2db32b3aea4b9ab892d32354ee68607586e622ba19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.12/ztcl-1.0.0-beta.12-aarch64-linux-musl.tar.gz"
      sha256 "bcf970444eb94adb9919d384e26b43dc27aa3e15309f994cc382ff549bbf4264"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.12/ztcl-1.0.0-beta.12-x86_64-linux-musl.tar.gz"
      sha256 "58f6da33a57af9a16a0df4ad3f256b86c7b58db0a8cd3140e3ccfe33f94093e6"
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
