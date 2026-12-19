# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.9/flight-manual-1.0.0-alpha.9-aarch64-macos.tar.gz"
      sha256 "b4152f0babfc53025fe2dbd56876b36db71f549c77be4a639e33e072da210fa5"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.9/flight-manual-1.0.0-alpha.9-x86_64-macos.tar.gz"
      sha256 "0894610d13b990e51dc39ad668dd1ea8bfed281857bd370ab44bdb472a80d5e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.9/flight-manual-1.0.0-alpha.9-aarch64-linux.tar.gz"
      sha256 "58b508490dd5103278e10952aa85f40850968e7bcfa4d7e49a06daaf83847b6e"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.9/flight-manual-1.0.0-alpha.9-x86_64-linux.tar.gz"
      sha256 "6b52963a699a56bc6f38045619aa34f232eab295a6c19055777e42c3e9bf9bcc"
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
