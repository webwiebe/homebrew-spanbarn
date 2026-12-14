class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.651"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.651.tar.gz"
      sha256 "d95b9550dfbf4fa04ad951bf9d94050abfb1a46e21b28de9b1a339f10d989b22"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.651.tar.gz"
      sha256 "a5bc92f5557350f5e55276f15f7c35c3c719a39e0c4dcbe9c8060783f413a334"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
