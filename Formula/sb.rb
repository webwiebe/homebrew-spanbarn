class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.596"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.596.tar.gz"
      sha256 "410291e6756d6b7ea442a5d15713f44f1bd49c91d016b268f01b30cdd18da276"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.596.tar.gz"
      sha256 "899873e8400f5215e451a2a8b2481142ce37807ea9916906e25dcce44f13c453"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
