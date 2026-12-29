class Veranda < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/veranda"
  version "0.13.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.13.0/veranda-darwin-arm64"
    sha256 "29e7e7147a6be8fe429a6868bedb2ae68d9c83813814970a1bc0f14180dedd41"
  elsif OS.mac?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.13.0/veranda-darwin-x64"
    sha256 "8665f50e8d9f5f3d50a87546933da230b7812b569dee705b3adb3f0b7204114b"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.13.0/veranda-linux-arm64"
    sha256 "698bf60e317cf34a08e4d43c7771dc75de428f1c4504bd5a6ca0486349189381"
  else
    url "https://github.com/ertembiyik/veranda/releases/download/v0.13.0/veranda-linux-x64"
    sha256 "d160e8f7e84b653fb8364ba52c9ee9dc2a8127f81249ea41656f150d44921408"
  end

  def install
    bin.install Dir["veranda-*"].first => "veranda"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veranda --version")
  end
end
