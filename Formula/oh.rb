class Oh < Formula
  desc "Answer small everyday prompts with tiny local models: routed by Jev, computed exactly in Rust"
  homepage "https://github.com/Bohdan-Meshcheriakov/oh"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Bohdan-Meshcheriakov/oh/releases/download/v0.1.0/oh-aarch64-apple-darwin.tar.xz"
      sha256 "0c26e495863b4e7281b8b257f13e180bb9580fa43fe04928a31d98a9e6913822"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Bohdan-Meshcheriakov/oh/releases/download/v0.1.0/oh-x86_64-apple-darwin.tar.xz"
      sha256 "ee2e93930c2add5fbfb1a361865e843f7b3219de788546959ca9c1ff9d1cfa31"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Bohdan-Meshcheriakov/oh/releases/download/v0.1.0/oh-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5b5a74a06733123126c6d366d4aeefaccee9f32c5c57dc617e21bc9b1a340754"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Bohdan-Meshcheriakov/oh/releases/download/v0.1.0/oh-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6317dc3f5dfaa6eca289ddb7c42d6e510c45c99be7fb71748312db8b1a185535"
    end
  end
  license "Apache-2.0"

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
      bin.install "oh"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "oh"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "oh"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "oh"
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
