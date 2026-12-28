class Veranda < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/veranda"
  version "0.11.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.11.0/veranda-darwin-arm64"
    sha256 "5a98ecd3fd0db8056e43e33b899650be030f7127394568563836f0cf9a1c63a1"
  elsif OS.mac?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.11.0/veranda-darwin-x64"
    sha256 "551e4061ee57e4022ef05a29904a9ff53605602ef940d4304e9d4f73d3f6c96c"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.11.0/veranda-linux-arm64"
    sha256 "f3c71880fda11d0d04ada954e8828fe3cbe390870f17f976c2b00038acb77bd1"
  else
    url "https://github.com/ertembiyik/veranda/releases/download/v0.11.0/veranda-linux-x64"
    sha256 "35b003f1841975a2c6deb6fc876fe8ed5097a5b15a13d04fdb3ed6cc661cfb11"
  end

  def install
    bin.install Dir["veranda-*"].first => "veranda"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veranda --version")
  end
end
