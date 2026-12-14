class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.680"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.680.tar.gz"
      sha256 "fb29fcfac1dc9c8ebf42201d091afd70976eada7fcb765f7bb1ca180f1f53251"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.680.tar.gz"
      sha256 "893615804a2e81babee620422aaddb4a4cd65a2c969b1c23ad6c865bed1ecdf3"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
