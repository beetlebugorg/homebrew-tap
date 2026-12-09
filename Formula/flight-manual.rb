# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.6/flight-manual-1.0.0-alpha.6-aarch64-macos.tar.gz"
      sha256 "52472da72223e07133e140c3ce308c7bb20236266b562cdeabcd4ff31889b715"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.6/flight-manual-1.0.0-alpha.6-x86_64-macos.tar.gz"
      sha256 "288d35622706cd34a9683b8f0cae865e61ad0a707e3cc3fe2b29e77408251e02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.6/flight-manual-1.0.0-alpha.6-aarch64-linux.tar.gz"
      sha256 "811f74c4d9f8bbdde6dda97863a4cb84fda99df0eed5bf1798a9822ceb43c688"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.6/flight-manual-1.0.0-alpha.6-x86_64-linux.tar.gz"
      sha256 "7f30616489390d32039e1f55d1e71938412f9c1628d5de6e91385a3292532fc2"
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
