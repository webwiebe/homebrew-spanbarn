class Sb < Formula
  desc "SpanBarn CLI — query traces, logs, metrics and prompt samples"
  homepage "https://github.com/wiebe-xyz/spanbarn"
  version "0.3.595"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/sb-darwin-amd64-0.3.595.tar.gz"
      sha256 "992fcc70d365a2551632691ed63ebb17200514d45d7eb4bab0214fc6fa2c8661"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/sb-darwin-arm64-0.3.595.tar.gz"
      sha256 "4f312d2604a8249e37b9655ac078f1828e0d692dd589258c58db2746da874345"
    end
  end

  def install
    bin.install "sb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sb version")
  end
end
