class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.675"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.675.tar.gz"
      sha256 "49aca0235c0d148890bce73d1a6046d7c4b7b933a771ae13acf5d7d8167546ed"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.675.tar.gz"
      sha256 "d6c53687dd81e8d5d8a96679c5ae2aad523361991556c0687952bb7422c609cb"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
