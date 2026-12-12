class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.617"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.617.tar.gz"
      sha256 "a4e73ff0864f16dbadc7b0279894af35b96e74451abe108a20650f59101832b1"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.617.tar.gz"
      sha256 "4735a54feb37042bf664c8339fb5c5d617e46535eb01cfbe8cf32bf691a2344b"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
