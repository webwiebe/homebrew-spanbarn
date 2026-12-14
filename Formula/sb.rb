class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.674"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.674.tar.gz"
      sha256 "3678e7b8095a213645f77c0a97656aee430a362ce7e3021cfc0dcdb8e6daba0f"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.674.tar.gz"
      sha256 "64a0dfff0119e73a22297e8722ef93e986707f02d07d74351815b8f39568bf73"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
