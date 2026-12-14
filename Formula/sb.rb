class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.659"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.659.tar.gz"
      sha256 "abb88da5719f527d715f23c9025f144f0bb083f575e7dac19a4f254740bb7a3b"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.659.tar.gz"
      sha256 "04c58eff26fb5a4106cd4869d303abc87c1aa0fff07fe47c8f39adf7d3b21497"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
