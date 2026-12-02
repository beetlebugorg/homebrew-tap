# The ztcl formula. packaging/homebrew/tap.sh in the ztcl repository
# writes this file for each release.
class Ztcl < Formula
  desc "Experimental sandboxed Tcl interpreter written in Zig"
  homepage "https://github.com/beetlebugorg/ztcl"
  version "1.0.0-beta.7"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.7/ztcl-1.0.0-beta.7-aarch64-macos.tar.gz"
      sha256 "0a01446a2948fe9e6320bb80fd2a02e7380c6a5a3a074e41c271c11d66cbf876"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.7/ztcl-1.0.0-beta.7-x86_64-macos.tar.gz"
      sha256 "517496ee8b1402163fcb137b85e3fa778638ba95d5fe4d7fb636ab67b08720a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.7/ztcl-1.0.0-beta.7-aarch64-linux-musl.tar.gz"
      sha256 "e882e76a952334e4526c1ea3a5a1c9585145ca324204c57d9506de0233278a4c"
    end
    on_intel do
      url "https://github.com/beetlebugorg/ztcl/releases/download/v1.0.0-beta.7/ztcl-1.0.0-beta.7-x86_64-linux-musl.tar.gz"
      sha256 "250c30835ee95a10c37ac0e689ac73c4ef05786dfd32281f9313c44e9ba2117d"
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
