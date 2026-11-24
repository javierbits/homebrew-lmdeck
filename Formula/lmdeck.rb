class Lmdeck < Formula
  desc "Run local LLM recipes: quant, engine, hardware, and multi-node"
  homepage "https://github.com/javierbits/lmdeck"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.2.0/lmdeck-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "75311bc8af82f56f0b2ecad18678b243c52531479afe4e0517650526f72f234f"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.2.0/lmdeck-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "2b353b70737435598018ee05fd3ba85d93cc8b76bb0a44e00f8be7cfbf50b46e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.2.0/lmdeck-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0adbfc0196a24eda38d3dac9df14051d63ddedc5a1a2dfe08ddae784a3345377"
    end
    on_intel do
      url "https://github.com/javierbits/lmdeck/releases/download/v0.2.0/lmdeck-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a5c1b5375bbd2cd67b240a562f4d7bf3fc095fc50ec744bcdb7d8b66c25e368"
    end
  end

  def install
    bin.install "lmdeck"
  end

  test do
    assert_match "lmdeck 0.2.0", shell_output("#{bin}/lmdeck --version")
  end
end
