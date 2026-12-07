# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.3/flight-manual-1.0.0-alpha.3-aarch64-macos.tar.gz"
      sha256 "bf3a0331318a8e556b6ce3fd3a281364d3cc721676607a74eee3963074b61c3e"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.3/flight-manual-1.0.0-alpha.3-x86_64-macos.tar.gz"
      sha256 "24dcda3258bc3c82af87e1f06cded7ac5d6ee5e6d57e56e932a1da71f3347eae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.3/flight-manual-1.0.0-alpha.3-aarch64-linux.tar.gz"
      sha256 "5b0890d47275dc43dd6f7eeb5a0f3e85fec5f001dacdb045bd6d23cbd644bf68"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.3/flight-manual-1.0.0-alpha.3-x86_64-linux.tar.gz"
      sha256 "7ea542106681170bc5a633e440aeed6f46e036b72496aa889f27d7e4e81c4426"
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
