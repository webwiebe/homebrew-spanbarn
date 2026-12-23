class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.703"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.703.tar.gz"
      sha256 "3b8cc9b456233e336ed7feb80883342ddd6ab9c8531cd32a4de88792470eb48e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.703.tar.gz"
      sha256 "1bf534a6ece4cf6e1dd393e2c8c3f33b5146ac316ce8a2842f60ad1291a6c637"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
