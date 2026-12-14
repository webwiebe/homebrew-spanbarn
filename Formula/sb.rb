class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.663"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.663.tar.gz"
      sha256 "6cfaf996cdb8d2147ac3a501e5b10ac3d8a6036741f5178e903eb5eef49e5250"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.663.tar.gz"
      sha256 "55cba1c7f383cd6f7d90aa57ae2c1bc52de2e18ddba13fd688d3d905a6691111"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
