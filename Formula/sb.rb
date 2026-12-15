class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.692"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.692.tar.gz"
      sha256 "9f7d903a6a37449ac48234248adb928305d9148076a2ad52274b42f5ac657130"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.692.tar.gz"
      sha256 "80e3f6a694f81c526b01a30b8cc085176e35fb40bbfe9f723b3a568e2fce5263"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
