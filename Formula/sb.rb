class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.679"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.679.tar.gz"
      sha256 "592069cd04d3ce3c0a74cc1858a3be65a8b060c629fdb7983cf7b6a6ac53c098"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.679.tar.gz"
      sha256 "59b869e804afe77cea0e4deb181d4821c06613c30e70a4051097151aee0c618c"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
