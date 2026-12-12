class Anacraft < Formula
  desc "Google Analytics for marketers: Claude audits your site and watches what moves"
  homepage "https://anacraft.dev"
  version "0.51.1"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.1/anacraft-v0.51.1-aarch64-apple-darwin.tar.gz"
      sha256 "5cbaf52d157bfd2e32dc636f09202c5895c1052af89668b05f845953c63c44cf"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.1/anacraft-v0.51.1-x86_64-apple-darwin.tar.gz"
      sha256 "a546aa71add2b89d3ea75b4779c38578aa7d77a75f9e9c93abe2f446158835ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.1/anacraft-v0.51.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "886034aa71fb4a7305280060c2c4804476e9c1c29871fc2f0588dbce0b66f238"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.1/anacraft-v0.51.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ccff62400965597de93fed6227d8943e10fef9ece2b8544fe0bc0b27eed22290"
    end
  end

  def install
    bin.install "craft"
    bin.install_symlink "craft" => "anacraft"
  end

  def caveats
    <<~EOS
      Run `craft` to sign in with Google, pick or set up your site, and see
      Claude's audit of what is missing and what to do, beside what moved.
      `craft dash` is the live dashboard; `craft --help` lists the rest.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/craft --version")
  end
end
