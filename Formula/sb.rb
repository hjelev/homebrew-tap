class Sb < Formula
  desc "Shell Buddy (sb)"
  homepage "https://github.com/hjelev/sb"
  version "0.15.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/sb/releases/download/v0.15.3/shell-buddy-aarch64-apple-darwin.tar.xz"
      sha256 "25fd45a46c340e837fa23f47638d36187eaa2fd3f245220415a7653216213784"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/sb/releases/download/v0.15.3/shell-buddy-x86_64-apple-darwin.tar.xz"
      sha256 "b83d95fae9fc648884181981d8aaa6dd33fe87c1a783e5ae2c8ba427eba9e6df"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/sb/releases/download/v0.15.3/shell-buddy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b6f3776863d4a255bc9aa51025a87217a9ca50961cd4033c4fe6a60f59c85a6b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/sb/releases/download/v0.15.3/shell-buddy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "43224e3fbd53d52e74a40fdb897321f7965d1ce7b6c7ce6333765b18ed12cda5"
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
