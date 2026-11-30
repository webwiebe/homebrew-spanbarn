class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.588"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.588.tar.gz"
      sha256 "519a1a9c9ebb759597a024721b4d03c365a6136ea2edb4b96acc5e1646dca688"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.588.tar.gz"
      sha256 "c6bbb9873ffe0795fdaf57b75f9ddd55c77b65f8d06ce0bc26aae60a66a6adcb"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
