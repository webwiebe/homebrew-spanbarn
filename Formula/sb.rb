class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.667"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.667.tar.gz"
      sha256 "ef1a2516661758da386a325cc75b6808d5a91e4c6118b1fae17f5eec448211e2"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.667.tar.gz"
      sha256 "9825a58d2f36b25cd4c0b37529702ca817126ce6a60551c6dac2b00ad59dd7aa"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
