class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.683"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.683.tar.gz"
      sha256 "439b540648b6d014577936af4f366a1247b6a452bf8b32b45ef2d93c0d02b9fa"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.683.tar.gz"
      sha256 "26b4b57aeed6c5b80ed679390b03fb8678f9e924150f8ae00b1193e5c7013e22"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
