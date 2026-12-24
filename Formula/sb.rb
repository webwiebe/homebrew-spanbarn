class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.712"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.712.tar.gz"
      sha256 "ed67d8fcf318137d6e71274bdfbe81297370201b66bd28bb729aa9097c97633b"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.712.tar.gz"
      sha256 "bbf54f27206bbbfa60a2cb54323c63176029b56541a55452b98f97e6dfe896a3"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
