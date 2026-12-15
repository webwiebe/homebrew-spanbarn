class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.691"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.691.tar.gz"
      sha256 "7bccc255033e108b3b159e8795e1ef5d9a6d7d1264421e5ed58db9cac089ae95"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.691.tar.gz"
      sha256 "4f5181b8e063e6b01b341b3ab66c5dfeeb1d3344207de25e2879a3fdec6093ee"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
