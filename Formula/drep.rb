class Drep < Formula
  desc "A local commit gate: runs the linters your repo configures, and sends changed code to an LLM for review"
  homepage "https://drep-ai.org"
  version "3.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.3.1/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "edf3406ab86c8706c026eaf2ca2e9ad1e1bccf102d52dcdc91d8a2d99eb7c800"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.3.1/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "cca8556db6130514bd658d5bde7063ea27033969d5ea4e7992d71b8395377a7b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.3.1/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "44a2ed113f9c81613788e8cd11d905fe90bf57bcec5a2d7bff6d87a393c7544b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.3.1/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4aabd8f2a052bf617701598b2bf78e23da50034a0e3f0fb5177f96fd3022fcde"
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
