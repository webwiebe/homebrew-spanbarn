class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.660"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.660.tar.gz"
      sha256 "a5891420efbb1b47201eaa21b944ac229ba717902a2c63177b413d279b779430"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.660.tar.gz"
      sha256 "5f7fd95e8e9594fcf7e96219ce30f8989e6ce35e4f266a0243a38be903a32156"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
