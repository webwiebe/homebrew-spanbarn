class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.682"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.682.tar.gz"
      sha256 "509a706d55de243906471fd8188a15dceb1b77ca078296eb3fa1cc9c7bb4a4f4"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.682.tar.gz"
      sha256 "ad0f2ab59d9cc014a767bc492092a88b21601bbdd7db7b10c08b0e910cf2b5b0"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
