class Tincan < Formula
  desc "Serverless peer-to-peer voice and text chat for your terminal"
  homepage "https://tincan.rs"
  version "0.4.1"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/bilalyazicioglu/tincan-cli/releases/download/v0.4.1/tincan-aarch64-apple-darwin.tar.gz"
    sha256 "720c659ac094474dab1e3f92add56e6b73bb3791b63e4f2b057e3712ff6805c0"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/bilalyazicioglu/tincan-cli/releases/download/v0.4.1/tincan-x86_64-apple-darwin.tar.gz"
    sha256 "9df3d0ba4ef0088c807e1abfba9035ce0fad8de7a917aa87531f84aab4257aa8"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/bilalyazicioglu/tincan-cli/releases/download/v0.4.1/tincan-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7eeba50bd0aedb9461436c40e5e306916e6a4e092f9ceb34eb91649aad3c8049"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/bilalyazicioglu/tincan-cli/releases/download/v0.4.1/tincan-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "473cf91c8e7df643d929c054bd00e1509ed6d3b1f89a18c32929ce9cd7675ac8"
  else
    url "https://github.com/bilalyazicioglu/tincan-cli/archive/refs/tags/v0.4.1.tar.gz"
    sha256 "65b04d123d474a157ee881ab24d54b22c874790a481366d2ba1229b9d20e90b3"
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
