class Veranda < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/veranda"
  version "0.7.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.7.0/room-darwin-arm64"
    sha256 "267a978643b82d15d165421e2de1b87fcfb3b20b0380d73374a354d1c817a055"
  elsif OS.mac?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.7.0/room-darwin-x64"
    sha256 "a709e97bef8505c189c61a34f5f7147136417b884891df43babd9e0ee020a9b2"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.7.0/room-linux-arm64"
    sha256 "b5c8724cfd7c6e2485f83c04cc88ec667425128a0a23ec89c846cc8ae186630a"
  else
    url "https://github.com/ertembiyik/veranda/releases/download/v0.7.0/room-linux-x64"
    sha256 "5fd171ea0c086e3ea81712902d3dcc09eec5d7d7d8bd5ee5480cbaa3281e9e75"
  end

  def install
    bin.install Dir["room-*"].first => "room"
    bin.install_symlink "room" => "veranda"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/room --version")
  end
end
