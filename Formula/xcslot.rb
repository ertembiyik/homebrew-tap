class Xcslot < Formula
  desc "Warm Xcode build slots for parallel coding agents"
  homepage "https://github.com/ertembiyik/xcslot"
  version "0.1.11"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if Hardware::CPU.arm?
    url "https://github.com/ertembiyik/xcslot/releases/download/v0.1.11/xcslot-darwin-arm64"
    sha256 "239fd1de1d46ae9b871697c000c4d1eff49bc3edf0f657cc1c79f289a68ae0e7"
  else
    url "https://github.com/ertembiyik/xcslot/releases/download/v0.1.11/xcslot-darwin-x64"
    sha256 "11bb70326bd0d37b3d11d82f23d30c5dc1177cc681bcbd1e8184486a31e1943c"
  end

  depends_on :macos

  def install
    bin.install Dir["xcslot-darwin-*"].first => "xcslot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xcslot --version")
  end
end
