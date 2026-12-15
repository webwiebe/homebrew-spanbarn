class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.690"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.690.tar.gz"
      sha256 "a26b96ce458f56e3524b6df2ea229472b9bf08a5615483a2c2cdde8ae6ce85e5"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.690.tar.gz"
      sha256 "0e535cba34a7b59fb1f09fedd13e25a4b691a5bbfeca62a7485bc3a8f35438d2"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
