class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.612"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.612.tar.gz"
      sha256 "4232d4cfd2d72ba2728cdcf10b6faffeee7809e3802fc7a55913631852736bf4"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.612.tar.gz"
      sha256 "7237a27bb4ada3398d7b0b6bdcc96f9b7e652433f854a5b32c8240114f79b553"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
