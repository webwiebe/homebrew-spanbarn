class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.685"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.685.tar.gz"
      sha256 "8f556ee6ec397e3a66e09264c32e5cd8431c57fb5cc2625fb408c820c0fda054"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.685.tar.gz"
      sha256 "7c1960f68eeb522edf300e2b34ccba405972ee29015bdfd876c067b06bf4af2d"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
