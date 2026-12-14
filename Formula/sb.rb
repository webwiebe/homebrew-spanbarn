class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.662"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.662.tar.gz"
      sha256 "e2cfd1bc2f492f3b5dc1e6f90b263c01097ad4be95b23f59d65359f7b3f92bb6"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.662.tar.gz"
      sha256 "46374cfb1eff593fb460197217fba421aee1cdfffc2d296b6a27a75e1034fa6e"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
