class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.641"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.641.tar.gz"
      sha256 "4c35aad151079c37bfd3e7d19d9131ffd26921de45cd518ce2870f301e65ff2f"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.641.tar.gz"
      sha256 "156f1eb93ac52ea7972c9a0bb5aec01c340f195db7ca22ebad7aac19c0e65b29"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
