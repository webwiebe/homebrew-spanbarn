class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.649"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.649.tar.gz"
      sha256 "1038c55eb4f3028b56d46abfcf055953d3c703974816a0b086dbc86a523a4d49"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.649.tar.gz"
      sha256 "63ea3cacf314ac5fff88f0d44d117805177e96a459b93699e6a9b37c4287deeb"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
