class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.701"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.701.tar.gz"
      sha256 "0ca25b9fcede47958a41f4156d5ffcd81301e544bbad5f5a2edbb4a5148a2ff6"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.701.tar.gz"
      sha256 "c0698eb4a038702b9182c9cf64be4b1ddc58d850366075e64d33a039e17de0b8"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
