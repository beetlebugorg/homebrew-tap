# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.12/flight-manual-1.0.0-alpha.12-aarch64-macos.tar.gz"
      sha256 "4f42c06d7b4d35506d94bc0bbee86bc7d3316cff7418051c9065d332ffdaa86e"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.12/flight-manual-1.0.0-alpha.12-x86_64-macos.tar.gz"
      sha256 "df520557bf4663919f112a2a6909af22d426c81c032f4c009636610f1fd6a962"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.12/flight-manual-1.0.0-alpha.12-aarch64-linux.tar.gz"
      sha256 "fc161e4cb9939a53ef4553dbebb303907a9341500360a2700593b5b6637081a6"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.12/flight-manual-1.0.0-alpha.12-x86_64-linux.tar.gz"
      sha256 "0cdd3100e1b8c52e6b6dcbf48242710dbe0faa054d00d678d28fc92fa782765a"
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
