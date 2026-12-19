class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.699"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.699.tar.gz"
      sha256 "c6aded8a47a4bb7aa5f761484342c53d9b1b61552b5266f625a526a6950e97eb"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.699.tar.gz"
      sha256 "b36fb89c7f346e735118df2dcbf82e1db7f8fd5fed2ec932da0755f9ead28084"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
