class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.630"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.630.tar.gz"
      sha256 "f8e3e8625cbab7bf4b94006a2b59faa7348beded65bfde239bdf909359fb30de"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.630.tar.gz"
      sha256 "15c4400b9aaf59a32eb2c6a4b7570cf121036d087b7228632b51f0e52d05f072"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
