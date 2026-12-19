# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.10/flight-manual-1.0.0-alpha.10-aarch64-macos.tar.gz"
      sha256 "02b47e29e3d5d3417594b5c0941debcf1530b7faa234dfac9195d4744ada1789"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.10/flight-manual-1.0.0-alpha.10-x86_64-macos.tar.gz"
      sha256 "6953ee584008f8000ac7d20efe056920586daf34a9c1c120dc054fbea7cc2cd5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.10/flight-manual-1.0.0-alpha.10-aarch64-linux.tar.gz"
      sha256 "bbff2c6346b160b9457f2f7cc510806c0e72bd6442aa6975003ed163325534b4"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.10/flight-manual-1.0.0-alpha.10-x86_64-linux.tar.gz"
      sha256 "54308f3365da8bb6bdc039d6f4776e91213bca592d0ced0ac6ed03172a2a3b23"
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
