class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.634"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.634.tar.gz"
      sha256 "e72799edab8bb2fe350e870f21cb601e39a7a2a139d8cdf95996d932d8bb5ac7"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.634.tar.gz"
      sha256 "10d1b19c52bab0ce1f7cff24c00dcc81a4eee4f85be8944b5972a2827a1d47d1"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
