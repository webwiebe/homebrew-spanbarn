class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.715"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.715.tar.gz"
      sha256 "fb9cd56a49289c98015318ef30bfee0cb3c90258d8a5114d9f64d2ba6dbe49a4"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.715.tar.gz"
      sha256 "7f82d25aece6ca0c7367b00300ea97675d0d69e76e05c3499b843c89c814d397"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
