# The ztcl formula. packaging/homebrew/tap.sh in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.9"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.9/ztcl-1.0.0-beta.9-aarch64-macos.tar.gz"
      sha256 "b6b6cd1de897596ed1a6124ffcf42370244d98f7b8dfd7371622dcaeec458811"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.9/ztcl-1.0.0-beta.9-x86_64-macos.tar.gz"
      sha256 "6ed2d6767b85ff7533304f76a219d1f2849bc527280d9de7e8560e9d52c2d850"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.9/ztcl-1.0.0-beta.9-aarch64-linux-musl.tar.gz"
      sha256 "cb6ad3b9a7a28ca92094e4b913e1a4576a396e1d1d20d9d3a91486fd8190cdbf"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.9/ztcl-1.0.0-beta.9-x86_64-linux-musl.tar.gz"
      sha256 "560b2f67e4422928f5908895d0737a41a4cf04d12e90d923de9419ad18e43dbf"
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
