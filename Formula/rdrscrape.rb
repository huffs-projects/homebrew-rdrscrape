class Rdrscrape < Formula
  desc "CLI scraper for Royal Road and Scribble Hub fiction, outputting EPUB"
  homepage "https://github.com/huffs-projects/rdrscrape"
  url "https://github.com/huffs-projects/rdrscrape/archive/refs/tags/0.1.0.tar.gz"
  sha256 "placeholder"
  license "GPL 3.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    man1.install "man/rdrscrape.1"
  end

  test do
    assert_match "rdrscrape", shell_output("#{bin}/rdrscrape --help", 2)
  end
end
