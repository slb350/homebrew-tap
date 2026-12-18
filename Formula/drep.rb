class Drep < Formula
  desc "Local commit gate with configured linters and LLM code review"
  homepage "https://github.com/slb350/drep"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.0/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "1b990ef95217b8dfb96ab995a11cdfa6d1628c4d40446b170c1cdc187fa57002"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.0/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "f4ec507ee205c6ced3c87faa440e09fdcca1aa06c7051e793079846585d71a03"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.0/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9146e53ea3148c2375f564a79cfc3c9fca740f7ed2ad5a98aaf0cdc9375828b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.0/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f5a3c1c65d73e8e9918bc17aa39d34f6c0dd1071ecae56b4d15a8c8944ef6eac"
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
