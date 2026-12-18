class Lmdeck < Formula
  desc "Run local LLM recipes: quant, engine, hardware, and multi-node"
  homepage "https://github.com/javierbits/lmdeck"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.4/lmdeck-0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "3072a2e26e608a461c6f0c190376952b2146e4517b17edfdfbbe9ad35129f79a"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.4/lmdeck-0.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "855a3003736bf777ad32a43326bdc82165d7b45480bbaad87858dcd39336966c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.4/lmdeck-0.3.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e2ee0cddfa62a0e84ef46776ecbbfe603e3f369b92e4ab56c5807844d3abb92"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.4/lmdeck-0.3.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7072175315f3325bb3b52cd77b01dab0b2c8fa320367d77db7f8b42b42f03b5a"
    end
  end

  def install
    bin.install "lmdeck"
  end

  test do
    assert_match "lmdeck 0.3.4", shell_output("#{bin}/lmdeck --version")
  end
end
