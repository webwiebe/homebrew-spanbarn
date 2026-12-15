class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.694"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.694.tar.gz"
      sha256 "74429ce52e19da0bd66e79e75fd4dfd2e608c172d5c1dd0a416f6c42f150313c"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.694.tar.gz"
      sha256 "d5bd5e12827c6b9bf8a52162fb682a4802455a958dcadfe4d3350309790cf054"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
