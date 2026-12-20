# The formula of Flight Manual. packaging/homebrew/tap.tcl of the
# flight-manual repository writes this file for each release.
class FlightManual < Formula
  desc "Docs site and PDF book from a folder of Markdown files"
  homepage "https://beetlebug.org/flight-manual/"
  version "1.0.0-alpha.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.11/flight-manual-1.0.0-alpha.11-aarch64-macos.tar.gz"
      sha256 "54c0515c31eb43d023a7c9372493b83dbd59df2c3834cb5097f7802eb3269fce"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.11/flight-manual-1.0.0-alpha.11-x86_64-macos.tar.gz"
      sha256 "3ce70e52dae06dee1e0bac8bbc412d8638ceff3c7c263ff00e87800845d650fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.11/flight-manual-1.0.0-alpha.11-aarch64-linux.tar.gz"
      sha256 "2b7aba3d011a4187175617e6b1c714bfa2aca6e518943c25a20a40609f81f553"
    end
    on_intel do
      url "https://github.com/beetlebugorg/flight-manual/releases/download/v1.0.0-alpha.11/flight-manual-1.0.0-alpha.11-x86_64-linux.tar.gz"
      sha256 "b541d7bc3bc1f12c0eb6f67ee93944bd90c4dc2164858ae443245e747f69520e"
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
