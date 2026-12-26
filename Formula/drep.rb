class Drep < Formula
  desc "A local commit gate: runs the linters your repo configures, and sends changed code to an LLM for review"
  homepage "https://github.com/slb350/drep"
  version "3.2.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.3/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "e217deb120198a9aaf9cc95639e7e5c1126ce707a2bbcee03bed14e28f6fc11a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.3/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "b5b6f89f28de3ae3f157185c21b59898da21c91a2289bc016392547fdd110875"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.3/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "720508d6f2a7396b89aa5deeadc6dcece9e5b761e4b0c39bb7d56d70d84d7a68"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.3/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "941c63cc822dd6877802e5e5cbd8cefa57548f41757a1e44a32982c34efe7d35"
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
