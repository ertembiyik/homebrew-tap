class Veranda < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/veranda"
  version "0.8.1"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.8.1/room-darwin-arm64"
    sha256 "6ef0dc7350b256d21c2f6bcce902a1c2d713b86f5bde2e3bdfe99f34dca901b8"
  elsif OS.mac?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.8.1/room-darwin-x64"
    sha256 "032124a77ef72d4635e9547159885c757b3775ddc5d0cab435f75f4553f5da1f"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.8.1/room-linux-arm64"
    sha256 "52caacc6b444c2b4472bd45fe43adb36eb4ba7ae181293368254d9cd711f986e"
  else
    url "https://github.com/ertembiyik/veranda/releases/download/v0.8.1/room-linux-x64"
    sha256 "c79c88be795532700e0bdd8e836762cbb05cd2bdf87d8c03166c07db1e352471"
  end

  def install
    bin.install Dir["room-*"].first => "room"
    bin.install_symlink "room" => "veranda"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/room --version")
  end
end
