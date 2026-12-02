class Drep < Formula
  desc "Local commit gate with configured linters and LLM code review"
  homepage "https://github.com/slb350/drep"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.1.11/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "8d153fde9b9b2fe0470c963d933490d1e746509b4440d50af58c1d32e8d6732b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.1.11/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "af12055bdbba26063ee71d492cdb0228e57ced2fe831dd78328abfd042405dc7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.1.11/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "18256ececb22292299d18caa54cb54a27464e5caddd8779219ac2dac75f72bc5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.1.11/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3d9ce5821221ae998527dba0733cae487f07c303e8d9b782c9463304baa44fb5"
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
