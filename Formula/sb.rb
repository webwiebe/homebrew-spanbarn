class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.615"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.615.tar.gz"
      sha256 "a24e9c45107b390e69d4429fcff6dc327aade58e46c077e1bec6a5e0ed2668f8"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.615.tar.gz"
      sha256 "ce76427c9ae3a0c6602a8368436063826d76c5ea9f12c24585789380d8c6b63b"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
