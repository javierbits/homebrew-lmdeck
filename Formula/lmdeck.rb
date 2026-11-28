class Lmdeck < Formula
  desc "Run local LLM recipes: quant, engine, hardware, and multi-node"
  homepage "https://github.com/javierbits/lmdeck"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.1/lmdeck-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "6b31de2097c7a2e965f1888356d35383b40e3e090fd61673a70e3190c18155ce"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.1/lmdeck-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "5dffc8b5d11cdb0940a616d7c6550394c6a5fb169cc62c6782c97a78ecca1bf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.1/lmdeck-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bfe682d2be3b29a3a338c5cfb7756064410669db61075cf37a53bf2b1eb27024"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.1/lmdeck-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d9e6b8b31ca9baf69868028b5afc04c83fe1e90e01882d998dbbef0d63f1770"
    end
  end

  def install
    bin.install "lmdeck"
  end

  test do
    assert_match "lmdeck 0.3.1", shell_output("#{bin}/lmdeck --version")
  end
end
