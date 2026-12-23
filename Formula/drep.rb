class Drep < Formula
  desc "Local commit gate with configured linters and LLM code review"
  homepage "https://github.com/slb350/drep"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.2/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "b0db3fd8489cddf96f508f6e75fdff594a36b624dc3425bacf9411ff83a596e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.2/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "c3b902f8eada9f7d2fb2699a60a8373156153941c3b5ed5a7bdb8df98fea1b6c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.2.2/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "264ca67aa10fad6fcb56db878f2960e19090e35814244b1fa78f8d2a2cce5b49"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.2.2/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "eb104f72314dbf0688f2468acb1b44351756f47c91550aba7d19740e20ad4a47"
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
