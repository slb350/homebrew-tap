class Drep < Formula
  desc "Local commit gate with configured linters and LLM code review"
  homepage "https://github.com/slb350/drep"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.1/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "c290813701fb39c6a435ab1c9852ae78e8887148bf5e7b718e7f062bcc7a01b6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.1/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "c8067d3d2d0b2129fb9d7f953baecaebd89058b74017de2fd4d222b9b3d6c46e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.1/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7fcdfe73007942f6f99a2c5e1e6c84b460a4fda54a1b218abfd41345f21bda41"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.1/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f2a14187097547782e4c77bf45cd89e20c784cb394944f5a8527c64208887d2f"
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
