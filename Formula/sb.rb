class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.642"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.642.tar.gz"
      sha256 "e42f0c79e26c5aa4a13ab557c4e51bc70ea2f802e87b193c00933bda54701e39"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.642.tar.gz"
      sha256 "bebe1ccfcde84d8ce5fc993148aa2465a9c3bd25be45eae58aa13441b35f7e1d"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
