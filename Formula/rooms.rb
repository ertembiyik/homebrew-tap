class Rooms < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/rooms"
  version "0.4.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.4.0/room-darwin-arm64"
    sha256 "43d27245b933a716131a791e64e3f1e2e39319a6704e5cdbe1f0a223750386ca"
  elsif OS.mac?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.4.0/room-darwin-x64"
    sha256 "eee203397a7c56c3b01a98c6bb1026856ff81025f5ae00f86861acb332af8f38"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.4.0/room-linux-arm64"
    sha256 "a537207f31561dacd8b7d214098cb51f6f5273a239a2ff41d0c98aaf71b31d89"
  else
    url "https://github.com/ertembiyik/rooms/releases/download/v0.4.0/room-linux-x64"
    sha256 "e1ea5311c4e8078d931a9a28633a177ed03dbd3297bd9f1dd6c52eb70d9e3dcf"
  end

  def install
    bin.install Dir["room-*"].first => "room"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/room --version")
  end
end
