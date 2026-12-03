class Tincan < Formula
  desc "Serverless peer-to-peer voice and text chat for your terminal"
  homepage "https://tincan.rs"
  version "0.4.2"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bilalyazicioglu/tincan-cli/releases/download/v0.4.2/tincan-aarch64-apple-darwin.tar.gz"
    sha256 "f0745ec8a946b6dbf0bac6453409effa11a9996a16d3b2dbbe1872d4e0ed1a7a"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/bilalyazicioglu/tincan-cli/releases/download/v0.4.2/tincan-x86_64-apple-darwin.tar.gz"
    sha256 "02f362bb9527ec12ef625b7efeef77a7e783b6d8616a77e1af1a24528696f65d"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/bilalyazicioglu/tincan-cli/releases/download/v0.4.2/tincan-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8c7777b62f8ea72b387aaf16f27689ee1dbff51b94bb3d5a4de15b50935aea2b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/bilalyazicioglu/tincan-cli/releases/download/v0.4.2/tincan-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "10720d444e65447c11119b82ade7aeb14d12aa2396e7e94437301ae231905bde"
  else
    url "https://github.com/bilalyazicioglu/tincan-cli/archive/refs/tags/v0.4.2.tar.gz"
    sha256 "d36aad0f4a4c5c2126dd3ac76caf14706e5381a2138757ec17f2d059979d31f3"
  end

  def install
    if File.exist?("tincan")
      bin.install "tincan"
    else
      system "cargo", "install", *std_cargo_args
    end
    generate_completions_from_executable(bin/"tincan", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tincan --version")
    assert_match "completions", shell_output("#{bin}/tincan --help")
  end
end
