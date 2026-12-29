class Drep < Formula
  desc "A local commit gate: runs the linters your repo configures, and sends changed code to an LLM for review"
  homepage "https://drep-ai.org"
  version "3.2.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.4/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "8cb196f29e00179a5e298dc35078d3358b47e66ea6a5479b063fc527f2ea5b5e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.4/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "04aaaa675934ca918ea9d3bf2acbd9b696d417e08c124332f35c9582ab3061dd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.4/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ff639c337abe4267bfe94e10a64cbfed82a4524ba53ce9f248a57d9ddff24dbf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.4/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c5a1e5a67c76a5cb07c090ef48cb91c14bf4ed49ea7d6dabe4f3f319c8986186"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "drep"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "drep"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "drep"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "drep"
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
