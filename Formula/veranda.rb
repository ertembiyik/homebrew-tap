class Veranda < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/veranda"
  version "0.10.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.10.0/veranda-darwin-arm64"
    sha256 "c2252d830e0b59db51ccaf3e33456b1015ae3bc6702c3476b3a7226d08f77387"
  elsif OS.mac?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.10.0/veranda-darwin-x64"
    sha256 "8e8002dbf62733a9459b8cb25f8ce7e23d10abf3a9ddc796fa6efd7ac8d53e15"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.10.0/veranda-linux-arm64"
    sha256 "ef2dddffa252d0fe70a4f6a37fed6f0c7e5e443a022dc1ca39ab4637d8a63b48"
  else
    url "https://github.com/ertembiyik/veranda/releases/download/v0.10.0/veranda-linux-x64"
    sha256 "14518ae2340285b4fe09f82ea5a8b807d2a893b1a67ce5e4a901b939e0e218e4"
  end

  def install
    bin.install Dir["veranda-*"].first => "veranda"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veranda --version")
  end
end
