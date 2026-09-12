# This file is generated automatically by the Apoxy release pipeline.
# Do not edit manually — the source of truth is in the apoxy repo at ci/main.go.
class Apoxy < Formula
  desc "Apoxy CLI - cloud-native API proxy"
  homepage "https://apoxy.dev"
  version "0.23.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.23.1/apoxy_Darwin_arm64.tar.gz"
      sha256 "9940b4e8e33a6b194a5d78b6fd2eb1251dfd3f06fc568236256f487e1eb12704"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.23.1/apoxy_Darwin_x86_64.tar.gz"
      sha256 "dda14d12a498b889ba7223cbd59d2480e7a3591695e6b4a7b2d54368e9b4db35"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.23.1/apoxy_Linux_arm64.tar.gz"
      sha256 "6fb4a3cdd707cdb7c8dd45b6070e02c3c11f3d8f29e77ab7803aedb9caf7d7eb"
    else
      url "https://github.com/apoxy-dev/apoxy/releases/download/v0.23.1/apoxy_Linux_x86_64.tar.gz"
      sha256 "3cc653d41d0fa4b2843befef8ebbcf6375836f2e15bc0d02ef6a5e81759a3f62"
    end
  end

  def install
    bin.install "apoxy"
  end

  test do
    system "#{bin}/apoxy", "version"
  end
end

