class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.655"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.655.tar.gz"
      sha256 "9ebfcfc147745fb51c45fdda598bbe94854f7b2bfa424e4cf8319ba7a02e7c5e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.655.tar.gz"
      sha256 "00d1549eb56d3025bbd92a70e4f467c01b3e6663ab44ae9eff5d2ba9bdc95405"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
