class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.618"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.618.tar.gz"
      sha256 "1193d734a3ea880b06545ea71aed5b341af58bead92b4e398f209a3a5685d512"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.618.tar.gz"
      sha256 "b72935a9f2ec20dab23f61430fa3c2e2c052c191aeed90f976bdfb1644d5bd0e"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
