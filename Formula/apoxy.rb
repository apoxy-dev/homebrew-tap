# This file is generated automatically by the Apoxy release pipeline.
# Do not edit manually — the source of truth is in the apoxy repo at ci/main.go.
class Apoxy < Formula
  desc "Apoxy CLI - cloud-native API proxy"
  homepage "https://apoxy.dev"
  version "0.24.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.24.2/apoxy_Darwin_arm64.tar.gz"
      sha256 "cb6e3112e7a6ebfcd657ac5731079da58d780ff8576da00f6fa55381bc611b00"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.24.2/apoxy_Darwin_x86_64.tar.gz"
      sha256 "30f8a4111eebbb4a21b062e1bc77e6139cb2685c20d4db87194a024a99eb6919"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.24.2/apoxy_Linux_arm64.tar.gz"
      sha256 "cc08cce999bda688786677d2b626526847fcd186224616274107e95e2f49cec3"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.24.2/apoxy_Linux_x86_64.tar.gz"
      sha256 "b276f100443745d53f03e590f2d31b7a13f6046259becb3fb89a2267048f6025"
    end
  end

  def install
    bin.install "apoxy"
  end

  test do
    system "#{bin}/apoxy", "version"
  end
end
