class Drep < Formula
  desc "Local commit gate with configured linters and LLM code review"
  homepage "https://github.com/slb350/drep"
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
