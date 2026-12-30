class Drep < Formula
  desc "Local commit gate with configured linters and LLM code review"
  homepage "https://drep-ai.org"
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
