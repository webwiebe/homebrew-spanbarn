class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.709"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.709.tar.gz"
      sha256 "bb626a7881c6e078a44b4cb660077fd3b569182b49129e0eb2122d8d4ecf9f1e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.709.tar.gz"
      sha256 "e9d63e61c2434e557a535f476a2cb7909f080d1462c0735c405ba49060ae0c49"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
