class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.716"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.716.tar.gz"
      sha256 "2219110d8b2474a58d863b03507f8e9f69c09882a096c76178c42177509c364c"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.716.tar.gz"
      sha256 "c4a0eb845bb46eef09a8525a1d5725a0c0835abf02bf3c27692ba2ad3de249ff"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
