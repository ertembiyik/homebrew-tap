class Veranda < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/veranda"
  version "0.8.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.8.0/room-darwin-arm64"
    sha256 "6d86e3cd8dae8635389268cdb2344063e2c9b51e921afc0fcbfc78a77eae665c"
  elsif OS.mac?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.8.0/room-darwin-x64"
    sha256 "97ccffa6fefc5bc382eb15b8e099af07e21b8dd1a85083622e796b30ccfd072a"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.8.0/room-linux-arm64"
    sha256 "6c2aeee9aea64adb3ee725cb081fdc6e82a9b2a11e325ad19be3e4c4f091112c"
  else
    url "https://github.com/ertembiyik/veranda/releases/download/v0.8.0/room-linux-x64"
    sha256 "05d970563dee71b81121218d25dfe4da38f3f2c164c8d1391312bb0e29e4c202"
  end

  def install
    bin.install Dir["room-*"].first => "room"
    bin.install_symlink "room" => "veranda"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/room --version")
  end
end
