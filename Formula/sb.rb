class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.661"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.661.tar.gz"
      sha256 "ea449baf915481f58b4c7a35621bd753141d39dec4aceb262d287d8e37bb93d5"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.661.tar.gz"
      sha256 "2a39ad274ebe7caa68d3e42a5b2b80d26b433e6da55b252f398e82a355347612"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
