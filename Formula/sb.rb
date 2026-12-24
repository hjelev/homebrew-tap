class Sb < Formula
  desc "Shell Buddy (sb)"
  homepage "https://github.com/hjelev/sb"
  version "0.14.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/sb/releases/download/v0.14.1/shell-buddy-aarch64-apple-darwin.tar.xz"
      sha256 "11a38a57062f14107482c521b4726c659270beb3a4ba8d0773f23ae2c07a329e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/sb/releases/download/v0.14.1/shell-buddy-x86_64-apple-darwin.tar.xz"
      sha256 "ccfa23975dbf0812d8d67a01260d7e82ea5448344168b217309f2233610c970c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/sb/releases/download/v0.14.1/shell-buddy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "afd9d41224c53c286d613d94f140bd5ac21ec227a1b6752990e8952afcbf9d82"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/sb/releases/download/v0.14.1/shell-buddy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "29c0a904530d2c3af8b62767682333c2f7a7ae46c553320d8a4b80f893b33ae2"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":          {},
    "aarch64-unknown-linux-gnu":     {},
    "armv7-unknown-linux-gnueabihf": {},
    "x86_64-apple-darwin":           {},
    "x86_64-unknown-linux-gnu":      {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "sb"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sb"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sb"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sb"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
