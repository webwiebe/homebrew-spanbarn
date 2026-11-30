class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.587"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.587.tar.gz"
      sha256 "0d96b9959cb07596eb45ec065c83d4ea866d45adc25219eb351a57613f7d6f2f"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.587.tar.gz"
      sha256 "72ca8adeca7b8406f0ec4a248657b9ec0b738334440f262013456fa92563c32c"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
