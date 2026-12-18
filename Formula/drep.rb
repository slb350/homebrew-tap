class Drep < Formula
  desc "Local commit gate with configured linters and LLM code review"
  homepage "https://github.com/slb350/drep"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.1.14/drep-ai-aarch64-apple-darwin.tar.xz"
      sha256 "4504f9ae253d18a495b42888bd90e46fdc403863117244f1053fb7dd13f8aeec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.1.14/drep-ai-x86_64-apple-darwin.tar.xz"
      sha256 "98d3216a499a659acdd74424530b82a1da9e2f6f32c40946e902259b59c49d23"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slb350/drep/releases/download/v3.1.14/drep-ai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3a5b554627eb81792ffa4a6a7dc24d977c329dc31277f431b382a1fb03360826"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slb350/drep/releases/download/v3.1.14/drep-ai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0b5740b82b288b69374993180a1614813f06ff337b302e4f4e04e23421f75dc5"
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
