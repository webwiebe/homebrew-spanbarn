class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.643"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.643.tar.gz"
      sha256 "591f2c43de87e4ae58723aa6e6670865c7812c7207dea40d5f555669712dd603"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.643.tar.gz"
      sha256 "678c93426021b75531271b0a5e70c52e6627aded98453ca88eb1e0ebfaccc2b9"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
