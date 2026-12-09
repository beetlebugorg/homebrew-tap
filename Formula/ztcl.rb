# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.15"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.15/ztcl-1.0.0-beta.15-aarch64-macos.tar.gz"
      sha256 "04a30dcfebd9697f787a067923cec9563fa5a069d91b1385afc677c149f3764a"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.15/ztcl-1.0.0-beta.15-x86_64-macos.tar.gz"
      sha256 "db6866f4d1fb66a271134aec54726d4bfc5837887f9f714fb28f9d537b190a70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.15/ztcl-1.0.0-beta.15-aarch64-linux-musl.tar.gz"
      sha256 "b84edafb3652414eabb8fb94d1f8cb6cd71f5eb45a89b4a8b70aec9f418a14cb"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.15/ztcl-1.0.0-beta.15-x86_64-linux-musl.tar.gz"
      sha256 "081bd22e099f831b5a98ba110c713dc5d921bb9245d4b5de8e166bda866f14a6"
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
