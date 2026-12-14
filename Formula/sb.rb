class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.644"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.644.tar.gz"
      sha256 "3cc157d065b2cc960b775cef71d4e167c92e584b421df1e0b1eaebca805f9223"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.644.tar.gz"
      sha256 "00f50db24e21bce4f2c38abdca9478216db0091d514df1e175d09457b8b70128"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
