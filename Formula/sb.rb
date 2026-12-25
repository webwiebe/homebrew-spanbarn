class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.717"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.717.tar.gz"
      sha256 "98150b2c95f00cce149c15c6a4147be7205ccd2612a4efe8a7a4ba16b90eaa3b"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.717.tar.gz"
      sha256 "82242af2ccf572a4259d384d1d59156d582450c08a1ff6aa1948c3cdc584a257"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
