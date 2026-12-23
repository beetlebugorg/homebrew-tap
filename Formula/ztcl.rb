# The ztcl formula. packaging/homebrew/tap.tcl in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.28"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.28/ztcl-1.0.0-beta.28-aarch64-macos.tar.gz"
      sha256 "9c29991f39f2e8186f06471dcc196d04a8632e8dccab17aec2671bc929dc7d1e"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.28/ztcl-1.0.0-beta.28-x86_64-macos.tar.gz"
      sha256 "3866c25f7ed67ed108e29659d9d6fa805b3655e0d2a612ac800a33dd9a017a14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.28/ztcl-1.0.0-beta.28-aarch64-linux-musl.tar.gz"
      sha256 "34b28fc1d2a81a2ce99a3d2bf33f4a54a91875a70fc030c32a3e43f8b9129dd7"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.28/ztcl-1.0.0-beta.28-x86_64-linux-musl.tar.gz"
      sha256 "b53ad539f67df4cffb56291da4b9bd32745593b1a28a17ea4ff58831340a7c40"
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
