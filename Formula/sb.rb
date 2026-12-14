class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.678"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.678.tar.gz"
      sha256 "fffb376ccfd02c6236d27bbe40832f042116a92524999b7d70bd5ce57e30657d"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.678.tar.gz"
      sha256 "cfaf92d42bca37bb0b3d7657a24fed2e960d0be5f974336bf9e14aa9a0b07ade"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
