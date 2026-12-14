class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.652"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.652.tar.gz"
      sha256 "6aa41ca871da8cd05c7a8a58e9efde020a210a4615c8d98d4ef44e5166cf36e4"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.652.tar.gz"
      sha256 "d7e692027f3ea3d2419eb831db8c1f55281b2e184c700a76e52e254afb20cb63"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
