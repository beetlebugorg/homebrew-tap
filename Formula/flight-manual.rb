# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.1/flight-manual-1.0.0-alpha.1-aarch64-macos.tar.gz"
      sha256 "6f9ad01d4a3b263b8a3e23516fda88ffe90fb8256ec5d839c891a3be8bc884df"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.1/flight-manual-1.0.0-alpha.1-x86_64-macos.tar.gz"
      sha256 "119bff2cbe7425acf68c2124baf591ce8161bbc86f35f28a2bb71e194782fea4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.1/flight-manual-1.0.0-alpha.1-aarch64-linux.tar.gz"
      sha256 "ddaf52168838336183e42007dee5ca14d68f4261547e6aac365f1c02e695e582"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.1/flight-manual-1.0.0-alpha.1-x86_64-linux.tar.gz"
      sha256 "f8da8a1be461ea2d3c414bb824b1d433fa12704acb3478489ae285ba88439902"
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
