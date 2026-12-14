class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.658"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.658.tar.gz"
      sha256 "df0d61d725dc46bbeaba0886cbf6b84d3e99a57ab5bf283c5f7515582ef8ead2"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.658.tar.gz"
      sha256 "6bc6147263893284ce468ebe7afa7f9cb00d82b2fbab525c0a6bb6b5694415a3"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
