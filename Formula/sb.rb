class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.589"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.589.tar.gz"
      sha256 "1ca995b1973e8c1499ada810b0ab2e1448692466ce3663ff5a1fc78b1deceb8a"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.589.tar.gz"
      sha256 "4c09ea4a843fab4f012bb616ffcaa2e4ff69f72f69b3e54439593fa4a2ae7bb8"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
