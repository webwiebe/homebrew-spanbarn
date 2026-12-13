class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.623"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.623.tar.gz"
      sha256 "a932716cefd2ee0e81c2fbd8e26cee46bc24d7755a32dc00a48b5027242a5621"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.623.tar.gz"
      sha256 "935bd43d6fec51fa4d73ead4f8890a33470377e3657907e0ea3d05bc2265b90f"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
