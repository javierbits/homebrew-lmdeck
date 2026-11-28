class Lmdeck < Formula
  desc "Run local LLM recipes: quant, engine, hardware, and multi-node"
  homepage "https://github.com/javierbits/lmdeck"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.0/lmdeck-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "78971217947e66a80f53669b7cc508c0b131f8b40421b8fc09eeaa9aeb25d76c"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.0/lmdeck-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "bcb99a6e5f60b4424a308182c9365f75be00a554027bbc57851c08d9bb94f866"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.0/lmdeck-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "52880109399f902ed4e139bb7f12b5475e2a4e066525c4252c331ca059bc7e6d"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.0/lmdeck-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "525db3494e78960f8b7c146922bcafd345cc940231293f036c79bd7d84630667"
    end
  end

  def install
    bin.install "lmdeck"
  end

  test do
    assert_match "lmdeck 0.3.0", shell_output("#{bin}/lmdeck --version")
  end
end
