# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.8/flight-manual-1.0.0-alpha.8-aarch64-macos.tar.gz"
      sha256 "04ef1aac8bf93b4fa4dd525d3e45a954e578d12b7640b776fd16072b79e1b0e7"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.8/flight-manual-1.0.0-alpha.8-x86_64-macos.tar.gz"
      sha256 "f20ff185cf978100ed76b2060a56dc92fe01ac810c96c98c93d9050f9b7b896d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.8/flight-manual-1.0.0-alpha.8-aarch64-linux.tar.gz"
      sha256 "dc896a35ccadd1525a175ea323d2d22a9dd53fd5a47e326face82a00150ae483"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.8/flight-manual-1.0.0-alpha.8-x86_64-linux.tar.gz"
      sha256 "bb1f0ca20a73ca9a85c2d7eebb721cd926cbeb45ef2c87aa972043c121caf3cc"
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
