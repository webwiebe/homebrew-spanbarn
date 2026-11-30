class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.584"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.584.tar.gz"
      sha256 "c1372c5e8324ce52dc300f2a25676dcd8fdb8a50f72419e0a2a9cc7f7ab7c61a"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.584.tar.gz"
      sha256 "f83ea72fbefb869baef592f910aee8de86f6c9e7329da0600437353c3d5438e1"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
