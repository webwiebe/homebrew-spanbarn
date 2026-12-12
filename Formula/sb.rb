class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.614"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.614.tar.gz"
      sha256 "17fe2351b7a148c5da46a32119fe5acc0bd4d761e3dd44dba68bc16832b5626b"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.614.tar.gz"
      sha256 "d5a862a1e0d12ef1a4cec1170f148212786851136aa25ba3c4d1657f97532438"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
