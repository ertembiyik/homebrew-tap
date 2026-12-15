class Rooms < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/rooms"
  version "0.4.1"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.4.1/room-darwin-arm64"
    sha256 "9f61748aa5847b34f377957eb3768affd06d551c0ac7ddf8f813d1a636576590"
  elsif OS.mac?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.4.1/room-darwin-x64"
    sha256 "6de089ea2baa2fe573f2e1744c4998d4774c3014ea49119e831842526f2f7e73"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.4.1/room-linux-arm64"
    sha256 "9de9ac221d5737b0fbd2b9b6e44e8c8bd50d4bdef7807b3b66f6d56fbe58d676"
  else
    url "https://github.com/ertembiyik/rooms/releases/download/v0.4.1/room-linux-x64"
    sha256 "8bfa8f31624158d7435a2f6ce1f60ddb571ad180de8502b6197b2170d58f37d6"
  end

  def install
    bin.install Dir["room-*"].first => "room"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/room --version")
  end
end
