class Lyrtui < Formula
  desc "TUI for Lyrion Music Server"
  homepage "https://github.com/hjelev/lyrtui"
  version "0.3.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/lyrtui/releases/download/0.3.2/lyrtui-aarch64-apple-darwin.tar.xz"
      sha256 "628a34268cc9fcd5a653b5944e3f9baecc103496119a4ff6075331f1431a00da"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/lyrtui/releases/download/0.3.2/lyrtui-x86_64-apple-darwin.tar.xz"
      sha256 "3d676b1e662b4fc8bbbaa5515bbc352ca950b277f69fc3087b161c0dbf50a73d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hjelev/lyrtui/releases/download/0.3.2/lyrtui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b805d7570a0f67ee13601d47396739a10008621e9825286c8041c7df76597c3f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hjelev/lyrtui/releases/download/0.3.2/lyrtui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8c03c2cb1366825d191d34caccf4de0506a3ec5685a3cd909c5c238066022067"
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
