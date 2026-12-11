# This file is generated automatically by the Apoxy release pipeline.
# Do not edit manually — the source of truth is in the apoxy repo at ci/main.go.
class Apoxy < Formula
  desc "Apoxy CLI - cloud-native API proxy"
  homepage "https://apoxy.dev"
  version "0.24.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.24.1/apoxy_Darwin_arm64.tar.gz"
      sha256 "9eefb31d44f13070b321a1fc02b7289d0e1a32e5f3b8ed81e933b705504b2f05"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.24.1/apoxy_Darwin_x86_64.tar.gz"
      sha256 "0b950c7778c50d03ee82b5e87f054dde414ada36728be6ab4fc84701f8b01763"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.24.1/apoxy_Linux_arm64.tar.gz"
      sha256 "6d978856618ed2e7a2f774dac28c9186da4b6754e77ed2ec163f2327f7e375ff"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.24.1/apoxy_Linux_x86_64.tar.gz"
      sha256 "a6fb67352c201111984b432354388e5f884dea9981108fe14b37b3318398ac58"
    end
  end

  def install
    bin.install "apoxy"
  end

  test do
    system "#{bin}/apoxy", "version"
  end
end
