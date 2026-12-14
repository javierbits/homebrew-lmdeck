class Lmdeck < Formula
  desc "Run local LLM recipes: quant, engine, hardware, and multi-node"
  homepage "https://github.com/javierbits/lmdeck"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.3/lmdeck-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "d4ff592498985c2027788e75cccc0a061d0377073896421500a57693e9a5d1c0"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.3/lmdeck-0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "aab012e3f517a096f504dcabbe0f79c6c86429216468d39139a87004350af2dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.3/lmdeck-0.3.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "507c6cb1c802dc50c89b0978608654f658052d69560912cf2e353279bc71be82"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.3.3/lmdeck-0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5c1aff3d5cae9b2c10cce1067bee21c20b9229955defb0c20eaf2d14f480506"
    end
  end

  def install
    bin.install "lmdeck"
  end

  test do
    assert_match "lmdeck 0.3.3", shell_output("#{bin}/lmdeck --version")
  end
end
