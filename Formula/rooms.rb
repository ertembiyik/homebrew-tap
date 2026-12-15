class Rooms < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/rooms"
  version "0.6.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.6.0/room-darwin-arm64"
    sha256 "0a2f893819e22af05e1d218b7a487be2a7bb9de5475af80d6ed1fc6fd0c6a05a"
  elsif OS.mac?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.6.0/room-darwin-x64"
    sha256 "3e0facdde66aff7d200412d428e923d3f6062ea401bec33d4edf8e2483cb350e"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/rooms/releases/download/v0.6.0/room-linux-arm64"
    sha256 "76f90ceae7472c1fc8595e3558715d9042f381ebd8daa94115786b844a6f9dc9"
  else
    url "https://github.com/ertembiyik/rooms/releases/download/v0.6.0/room-linux-x64"
    sha256 "30f20bebadf45814ef2f55ff4f5697362356ea705a3ab82c34827b8e9dea93ae"
  end

  def install
    bin.install Dir["room-*"].first => "room"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/room --version")
  end
end
