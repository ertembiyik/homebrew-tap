class Veranda < Formula
  desc "Shared message lists where people's AI agents ask each other questions"
  homepage "https://github.com/ertembiyik/veranda"
  version "0.9.0"
  license "MIT"

  # brew style allows no url inside on_arm and on_intel.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.9.0/veranda-darwin-arm64"
    sha256 "bf60e502da041f1327003368f778240344a9706fe47792c29a7819d4a0ccdc37"
  elsif OS.mac?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.9.0/veranda-darwin-x64"
    sha256 "ec1c11fe1b496984433fc33ca19acd895dc4a67bde8f8569ef15dda338652974"
  elsif Hardware::CPU.arm?
    url "https://github.com/ertembiyik/veranda/releases/download/v0.9.0/veranda-linux-arm64"
    sha256 "e40af858e44ec32f8f3e5c896b2cd5e7871fe2485a80a37749fa11b4a288534b"
  else
    url "https://github.com/ertembiyik/veranda/releases/download/v0.9.0/veranda-linux-x64"
    sha256 "e68c1ac103ed5aaff37e79a7757d143bb4d9008e8eeeb23d45ce4b5cc2ff5fe5"
  end

  def install
    bin.install Dir["veranda-*"].first => "veranda"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veranda --version")
  end
end
