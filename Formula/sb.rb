class Sb < Formula
  desc "Shell Buddy (sb)"
  homepage "https://github.com/hjelev/sb"
  version "0.14.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/sb/releases/download/v0.14.3/shell-buddy-aarch64-apple-darwin.tar.xz"
      sha256 "764695e5efd25a844119ef3c8af75059087f022020792d496a24a801c497a8fe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/sb/releases/download/v0.14.3/shell-buddy-x86_64-apple-darwin.tar.xz"
      sha256 "e89fc33883bbd7f73cf6f0d99fb9ce1a12c79dceeb2c10c17e1ec0bd16d1a6e7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/sb/releases/download/v0.14.3/shell-buddy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8869c22ae6e8bad04b6e80cf7b0df97fb4918f850a4207fb38f9c7d257d38022"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/sb/releases/download/v0.14.3/shell-buddy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4b3e44ffd4a09ad4f5f784dda2b0be3d4143170bd5dcdc7f0306fdd0074da15e"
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
