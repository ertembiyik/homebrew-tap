class Xcslot < Formula
  desc "Warm Xcode build slots for parallel coding agents"
  homepage "https://github.com/ertembiyik/xcslot"
  version "0.1.12"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if Hardware::CPU.arm?
    url "https://github.com/ertembiyik/xcslot/releases/download/v0.1.12/xcslot-darwin-arm64"
    sha256 "2f973ea471336f46f72afb44c237684608ea655b0d4a28ea39cc01917158a447"
  else
    url "https://github.com/ertembiyik/xcslot/releases/download/v0.1.12/xcslot-darwin-x64"
    sha256 "c7ffcb4931a6a09410281dc3dffda4a03a2efa3716a1a9ebd28960eef0e8812d"
  end

  depends_on :macos

  def install
    bin.install Dir["xcslot-darwin-*"].first => "xcslot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xcslot --version")
  end
end
