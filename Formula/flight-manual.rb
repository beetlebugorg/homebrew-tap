# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.7/flight-manual-1.0.0-alpha.7-aarch64-macos.tar.gz"
      sha256 "97c2d4174c0df29b8ec1a718c0d350769d33b94722ebc06a766573fb8af489f7"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.7/flight-manual-1.0.0-alpha.7-x86_64-macos.tar.gz"
      sha256 "817a397e620cd667560364ed5ab445dfe3b697f1d12ff8bcb42c6228088001ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.7/flight-manual-1.0.0-alpha.7-aarch64-linux.tar.gz"
      sha256 "812b83f99b6ebc4693a2f2ae58977c10dd0b439d945877430f747dd1532fce07"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.7/flight-manual-1.0.0-alpha.7-x86_64-linux.tar.gz"
      sha256 "b7154fd84080a33f242229df412d1ae90dd24ead107b7d0ebb871258a6e486f8"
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
