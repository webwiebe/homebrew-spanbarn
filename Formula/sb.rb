class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.586"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.586.tar.gz"
      sha256 "fff6b6a5ae43840c82e8b9f161838f0851c5058f7e90a2929819f6a22615b6cf"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.586.tar.gz"
      sha256 "1c3cf3491198dc2c064c46404f48091a8b3ba0c33b57b355976fcb57aab80939"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
