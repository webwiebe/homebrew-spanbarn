class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.650"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.650.tar.gz"
      sha256 "216cb93cd374372b63e2ade402d499e70d2b62fa522d93e4faef26a682f6ef22"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.650.tar.gz"
      sha256 "9480226555ec4ba159bdfdf7f5a7a96f92a65b559adbfddb6782a980851b9af0"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
