class Rooms < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/rooms"
  version "0.5.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.5.0/room-darwin-arm64"
    sha256 "d5d8d0fb43404a08337d37e3ca34162e635370a89a6d0b1e25db236bc3303dbe"
  elsif OS.mac?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.5.0/room-darwin-x64"
    sha256 "878f2603edc47df2c211c5ff2f9b2041d0ba6c4f0ae374bde47ccbfb81f3f694"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.5.0/room-linux-arm64"
    sha256 "951c961e316e69eefc1426463cb56e03f6e54768b1b555a94393d75b766ce505"
  else
    url "https://github.com/ertembiyik/rooms/releases/download/v0.5.0/room-linux-x64"
    sha256 "ab88d3c49d13cc2cc84e7ef5b80f5ccd6dffeacf351b8fb721f4d5458fec74e0"
  end

  def install
    bin.install Dir["room-*"].first => "room"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/room --version")
  end
end
