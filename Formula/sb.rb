class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.710"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.710.tar.gz"
      sha256 "6a518fea6f0672185136690cc69b2bc08ed60aaa157652a7d012e94a497e68cb"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.710.tar.gz"
      sha256 "61b63abe0ce7fa3701fff6b3f0aa7464d920d12393ffe178e5b664c57d287ade"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
