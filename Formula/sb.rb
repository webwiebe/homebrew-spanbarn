class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.676"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.676.tar.gz"
      sha256 "c6d247af0677e3ef4c064758a4e791b1bcc7eeced0675b17169ac2e81f63884a"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.676.tar.gz"
      sha256 "dad579528ca94abdc974b2e954ab0b40cc546578984b309bcc4086bcaccbf96f"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
