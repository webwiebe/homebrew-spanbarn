class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.713"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.713.tar.gz"
      sha256 "f8f8583e4248bd3a1795b3855bb918b20aa84c4db0534fdb7c621a78ddbc57fd"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.713.tar.gz"
      sha256 "69591d0ab31a356bb41fa41c5942be95ed0d31c33fb9bb87c2da783016e0a108"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
