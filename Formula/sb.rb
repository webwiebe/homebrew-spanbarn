class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.708"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.708.tar.gz"
      sha256 "265793d2202a2dac1ece1c182a9d4f088d5050230b4a531893b5e6793d17392e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.708.tar.gz"
      sha256 "4651baecd2667a6cfe9a94371ce1d79faed20995fe0e35ee46196a1b63af042d"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
