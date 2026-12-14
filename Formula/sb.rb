class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.654"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.654.tar.gz"
      sha256 "d37e28d196d675afc9ecaaeda1bd1fd8d64bfb6c8f0be7bb67f8ee38842d0ac0"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.654.tar.gz"
      sha256 "7c1ae8a0e6f3b43aa2fb8f338d8ea90f509d5320360a5f272f387af8958872d3"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
