# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.2/flight-manual-1.0.0-alpha.2-aarch64-macos.tar.gz"
      sha256 "3bb56a52e3f2d1eb28a4d7991c2bf18f719916e499091a555daf5f2cab63d1d3"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.2/flight-manual-1.0.0-alpha.2-x86_64-macos.tar.gz"
      sha256 "e86ea1c1721973976cc435dfac072828d7fa085e94914afae0e161858d594160"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.2/flight-manual-1.0.0-alpha.2-aarch64-linux.tar.gz"
      sha256 "5df3aa0ebfcbef0229f3930585a5d0bcef6830326949bd30daf24fd2a64afd46"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.2/flight-manual-1.0.0-alpha.2-x86_64-linux.tar.gz"
      sha256 "fb9bb3361f303106ee1fa451725225d5b15365d32e92417ac641f452076a27c5"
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
