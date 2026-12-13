class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.629"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.629.tar.gz"
      sha256 "6595a78fb99d36d8ba536fbd9c471f088f26ad377a4daa56ae5f23a027ce96be"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.629.tar.gz"
      sha256 "8df4af4f804e0f418252210841ab698c8cb8d345aeddb8704127b56b496bd649"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
