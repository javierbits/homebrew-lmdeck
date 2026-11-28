class Lmdeck < Formula
  desc "Run local LLM recipes: quant, engine, hardware, and multi-node"
  homepage "https://github.com/javierbits/lmdeck"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.2/lmdeck-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "27769c5462139a3ae4b35639aa1a6ff9703b7194a52144625fba5fe70abcee3d"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.2/lmdeck-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "b504880e7872c9390631d49c1df97bb67520631732a8622dcd3dd302c6731eab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.2/lmdeck-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b32889ca48f7bb6e55171b95f36e6177f60a707688c47a953f683e0e9449fe5"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.2/lmdeck-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f39dca3e515deb39f8be2cc24b521cad45da3b59f230ac56e1c5901cbb5d957a"
    end
  end

  def install
    bin.install "lmdeck"
  end

  test do
    assert_match "lmdeck 0.3.2", shell_output("#{bin}/lmdeck --version")
  end
end
