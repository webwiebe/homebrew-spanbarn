class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.585"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.585.tar.gz"
      sha256 "2e045feb70cc05381df44070a3a333b5dc64fe0de662a5c3a5a081cd9ba22b43"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.585.tar.gz"
      sha256 "f4bd49b07392734434388afe2afcbd807e7eed4e708c4b17add713d5cc790c25"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
