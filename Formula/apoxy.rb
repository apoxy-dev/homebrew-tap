# This file is generated automatically by the Apoxy release pipeline.
# Do not edit manually — the source of truth is in the apoxy repo at ci/main.go.
class Apoxy < Formula
  desc "Apoxy CLI - cloud-native API proxy"
  homepage "https://apoxy.dev"
  version "0.23.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.23.0/apoxy_Darwin_arm64.tar.gz"
      sha256 "3ebd82858695dac5665683278b39d8c390d76ee2bdb78c53cc80ff42c2a889c1"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.23.0/apoxy_Darwin_x86_64.tar.gz"
      sha256 "6d4ea5ed03facc438332761f3fcac95f6b9f1202f78ec76474e742038ef959c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.23.0/apoxy_Linux_arm64.tar.gz"
      sha256 "a5fa8b17aef3be76d1e26bef64130e478da7bce80af0ec5763027f330502b811"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.23.0/apoxy_Linux_x86_64.tar.gz"
      sha256 "e86901de0e5eeaaf39a42bbf8ec77644174cd82d5167ec44f60ae9758735b5f5"
    end
  end

  def install
    bin.install "apoxy"
  end

  test do
    system "#{bin}/apoxy", "version"
  end
end

