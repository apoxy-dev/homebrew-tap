# This file is generated automatically by the Apoxy release pipeline.
# Do not edit manually — the source of truth is in the apoxy repo at ci/main.go.
class Apoxy < Formula
  desc "Apoxy CLI - cloud-native API proxy"
  homepage "https://apoxy.dev"
  version "0.21.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.21.0/apoxy_Darwin_arm64.tar.gz"
      sha256 "c771cd885ff65c73d6983034d494176e27d51c1f882aa8bad40c4869c0c7c043"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.21.0/apoxy_Darwin_x86_64.tar.gz"
      sha256 "0d5073348ea5302fef1acdc9876266ac7d6a69ad98a21657abdddafdae2da18b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.21.0/apoxy_Linux_arm64.tar.gz"
      sha256 "22a3b2a2f13afbb3c9dcb813aee6a7f40763f807b7a82de521e5bae98c4ea1b3"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.21.0/apoxy_Linux_x86_64.tar.gz"
      sha256 "3e4c20a5c0760d535613e3a3f6d62f9773d7bc628f699f0df6ecdad76302051b"
    end
  end

  def install
    bin.install "apoxy"
  end

  test do
    system "#{bin}/apoxy", "version"
  end
end

