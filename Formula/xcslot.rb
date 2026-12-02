class Xcslot < Formula
  desc "Warm Xcode build slots for parallel coding agents"
  homepage "https://github.com/ertembiyik/xcslot"
  version "0.1.10"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if Hardware::CPU.arm?
    url "https://github.com/ertembiyik/xcslot/releases/download/v0.1.10/xcslot-darwin-arm64"
    sha256 "302f2a6353155b714fad953bd35f0efa9bb81f5d2fc1cc173b55089b55b89ab9"
  else
    url "https://github.com/ertembiyik/xcslot/releases/download/v0.1.10/xcslot-darwin-x64"
    sha256 "5bce969d4b33eb232e308dc010dc509d70db3b69cc8639e9a3a6f1e07ff001f1"
  end

  depends_on :macos

  def install
    bin.install Dir["xcslot-darwin-*"].first => "xcslot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xcslot --version")
  end
end
