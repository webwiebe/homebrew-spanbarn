class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.688"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.688.tar.gz"
      sha256 "9e7afdeed2ce52abbf0148d3a4118ae520d26ef19a7877bd7e3d1a1103820dde"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.688.tar.gz"
      sha256 "b0c31a8e744440212c65bf4b2b686e87f41fd5dc95a9905f60e0ae788af3770c"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
