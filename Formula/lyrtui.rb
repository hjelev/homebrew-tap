class Lyrtui < Formula
  desc "TUI for Lyrion Music Server"
  homepage "https://github.com/hjelev/lyrtui"
  version "0.3.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/lyrtui/releases/download/0.3.3/lyrtui-aarch64-apple-darwin.tar.xz"
      sha256 "4e8fd1ab99447fb1933d43873cce582df6cc7398fc0e462af4b2471b4590aab4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/lyrtui/releases/download/0.3.3/lyrtui-x86_64-apple-darwin.tar.xz"
      sha256 "6937882d2ab032a18e904e0f55782962ddd9a7b0d01bfb551d7ecb2977a59091"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/lyrtui/releases/download/0.3.3/lyrtui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "867883ecea384c81168de54b772ec7794819c2b77193d8c0118b7447e6beb6fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/lyrtui/releases/download/0.3.3/lyrtui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "77136390249dfb273c3fc05a5de9567369261d689039ea1464b9ec5394e944da"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "lyrtui"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lyrtui"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lyrtui"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lyrtui"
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
