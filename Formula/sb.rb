class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.711"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.711.tar.gz"
      sha256 "7e921ec42862e8c1d29aebc33ebc277e5f487d4a1cb0cf5bc7a63db3448b90a0"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.711.tar.gz"
      sha256 "5cb5b66de7254fe83fb09866cfd263f164493a1277ca425e73d6cc2c2663fe87"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
