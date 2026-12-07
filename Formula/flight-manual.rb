# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.5/flight-manual-1.0.0-alpha.5-aarch64-macos.tar.gz"
      sha256 "2f77f9f102a40583e9ab0c209b1560ec69e6f5eaa3043ed1a13ca26881e1d1da"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.5/flight-manual-1.0.0-alpha.5-x86_64-macos.tar.gz"
      sha256 "725b751d75c52dc65fa82752642636e547bb67ab24a7216830f6cf505c379590"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.5/flight-manual-1.0.0-alpha.5-aarch64-linux.tar.gz"
      sha256 "a16c798f029c7afd9e2a82f2bd5d302222ecee66d9220321aa1e88cd058d099f"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.5/flight-manual-1.0.0-alpha.5-x86_64-linux.tar.gz"
      sha256 "f4889c10ca80af1f523f393d1faca9386588e4ac95e722757e2928bd80808b7a"
    end
  end

  def install
    bin.install "flight-manual"
    doc.install "README.md", "CHANGELOG.md"
    (share/"licenses/flight-manual").install Dir["licenses/*"]
  end

  test do
    assert_equal "flight-manual #{version}", shell_output("#{bin}/flight-manual --version").strip
    (testpath/"site.fm").write <<~EOS
      format 1
      title Test
      url https://example.com/
      pages {
          index.md "" Test
      }
    EOS
    (testpath/"index.md").write "# Test\n\nOne page.\n"
    system bin/"flight-manual", "build", "out"
    assert_path_exists testpath/"out/index.html"
  end
end
