class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.606"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.606.tar.gz"
      sha256 "d307d54e8d33bd1b172c5c84305594e74edd05eb8718398a860b7ef597dff4eb"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.606.tar.gz"
      sha256 "37c472efa6a92d7634f40b3415f6fc85ebe86602f5bf6cce6afab95ea439fdd3"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
