class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.591"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.591.tar.gz"
      sha256 "364a2767168dc2ab78bec044789896a24ab41e0daf928adc455b4dbd7060e5c2"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.591.tar.gz"
      sha256 "9dc931e14fe14445532a6f2a2a12eabbbfc2c8fbd914a976a06422379bc13a0b"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
