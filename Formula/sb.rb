class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.714"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.714.tar.gz"
      sha256 "2530558425153a513cefc6108755f7a66be49615b04d8665e5e911e3ba7db10e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.714.tar.gz"
      sha256 "c5cf660cd28526f39f6806c7c17bf10fcfc0982cc1bdb2b898cdc57205d55b98"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
