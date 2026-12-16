class Drep < Formula
  desc "Local commit gate with configured linters and LLM code review"
  homepage "https://github.com/slb350/drep"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.1.13/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "91ff9687fcd8ad7a19e7e284cf9f4105e179d23f33a83959eb27147a8efd2300"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.1.13/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "f829aec4d305769f3b3147959f714d87b33e4417893fde8df8c6df2c7072701f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.1.13/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b2a0f605d0f80ce69da538700c34f1462aa52950a35354fcdb45d61b92b8fd5f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.1.13/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f620c616a0f4ae64342130309750be23a0f08cff4f179a3d3c28d3443edce8fb"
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
