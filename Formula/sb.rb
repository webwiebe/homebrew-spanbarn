class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.599"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.599.tar.gz"
      sha256 "7cfdae1dd1db5a895d7d4435d03f5cacc96376719d5bf9f270492f322dbb276e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.599.tar.gz"
      sha256 "610062f9e696d6b2124cffa861c942a17ca8b4a52964083016db52b4e30961e9"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
