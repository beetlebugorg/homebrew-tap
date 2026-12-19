# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.24"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.24/ztcl-1.0.0-beta.24-aarch64-macos.tar.gz"
      sha256 "4e785b0e8cef32d3655d68cc1384756db701040c88c012aed51c9bb36d7efcb3"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.24/ztcl-1.0.0-beta.24-x86_64-macos.tar.gz"
      sha256 "5162270b7ded5e924271f41697ee8e9ee2684d9456ba745e7a586b4dd81f09f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.24/ztcl-1.0.0-beta.24-aarch64-linux-musl.tar.gz"
      sha256 "bcc2d770c30bab1c8e0b9dba484bbd0480f824898e4e8cbffd308cb07470db6e"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.24/ztcl-1.0.0-beta.24-x86_64-linux-musl.tar.gz"
      sha256 "2372b4a1298c2acff15aa56f1c46eb1ec94d60f544e1edb8c643245288fb5b12"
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
