class Veranda < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/veranda"
  version "0.12.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.12.0/veranda-darwin-arm64"
    sha256 "c1f21376f048f2545c918395d628093ae1678aa9555f0de304d51293e551d332"
  elsif OS.mac?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.12.0/veranda-darwin-x64"
    sha256 "acc0ad61d1b396087d568edbccebce5ae1556a43c5af646567e017fbfe1f6964"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.12.0/veranda-linux-arm64"
    sha256 "7e11bee1389a9bc33414ed9a240078a20ff78c1f4041d7500c533ae79ddc8c64"
  else
    url "https://github.com/ertembiyik/veranda/releases/download/v0.12.0/veranda-linux-x64"
    sha256 "08288e4f02c1d44db1c2ea8f98731d7829aab4b109e8d0cdbc4050cb099f84d8"
  end

  def install
    bin.install Dir["veranda-*"].first => "veranda"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veranda --version")
  end
end
