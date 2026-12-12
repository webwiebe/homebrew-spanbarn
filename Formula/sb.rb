class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.609"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.609.tar.gz"
      sha256 "21144e8fd593b2ea04b6376569ec0eb6c95097a9787a287c12e028b1efa8f661"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.609.tar.gz"
      sha256 "949585146dbe70955a551c634a62fb3ae6e6c4a798dbf3f6b4df349b344f8355"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
