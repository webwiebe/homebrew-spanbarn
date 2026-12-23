class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.702"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.702.tar.gz"
      sha256 "a12246df5d1c42c06e9d8f5c9cd893e9506a52ffbb8b30fde05f4f2ac7ea6d72"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.702.tar.gz"
      sha256 "65e1f565ca1194fc059f05c911c6b6ba8ee10203b3bb0fe5def3b6931734e362"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
