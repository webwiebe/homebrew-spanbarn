class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.666"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.666.tar.gz"
      sha256 "4594c24f9fb00decb0fe5998a29f5dfbfb3fcb389124600323271ae45b259fe2"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.666.tar.gz"
      sha256 "022335f8c33787679ae3b7bdafd1479054baeb14bd24b924c0c7bc54ad6a9dd6"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
