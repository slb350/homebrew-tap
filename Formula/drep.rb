class Drep < Formula
  desc "Local commit gate with configured linters and LLM code review"
  homepage "https://github.com/slb350/drep"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.1.12/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "6067be2a02802c8c64e5c20df0aaee25f07ad40bc19b9891543e7defb25cd8bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.1.12/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "5ffa1a2832c1052a1b6562278e4c5e512a05eb2b8a0a0b21d74d02a8890f60ba"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.1.12/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "26808cd4bef49cb04343efa57d238c28ece2a36290b1214c5b1d5e4daaa96520"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.1.12/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2872a7f8d72b5278d74f1240940f49141049df92aec6f2ce74c61baa41615330"
    end
  end
  license "MIT"

  def install
    bin.install "drep"

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_equal "drep #{version}", shell_output("#{bin}/drep --version").strip
  end
end
