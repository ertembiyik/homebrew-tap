class Xcslot < Formula
  desc "Warm Xcode build slots for parallel coding agents"
  homepage "https://github.com/ertembiyik/xcslot"
  version "0.1.9"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if Hardware::CPU.arm?
    url "https://github.com/ertembiyik/xcslot/releases/download/v0.1.9/xcslot-darwin-arm64"
    sha256 "10e203cbc2f9192406505fb80094c5b1568ace9d25276f761a887d2b92dba1dc"
  else
    url "https://github.com/ertembiyik/xcslot/releases/download/v0.1.9/xcslot-darwin-x64"
    sha256 "bba965badf304fa6029c8ca74fbc3fe381dcb923baaf9c9ef9ff47360f859bb9"
  end

  depends_on :macos

  def install
    bin.install Dir["xcslot-darwin-*"].first => "xcslot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xcslot --version")
  end
end
