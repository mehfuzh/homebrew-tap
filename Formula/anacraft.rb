class Anacraft < Formula
  desc "Google Analytics for marketers: Claude audits your site and watches what moves"
  homepage "https://anacraft.dev"
  version "0.51.4"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.4/anacraft-v0.51.4-aarch64-apple-darwin.tar.gz"
      sha256 "24abd9ae561edb4befffb1dd3a7a3df3b36fbf782889d4bace514cbaca4fb1cf"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.4/anacraft-v0.51.4-x86_64-apple-darwin.tar.gz"
      sha256 "755105b210defbfb4555c9e84eb0c709e8446e89c85fb6abba1faa38d5f0a419"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.4/anacraft-v0.51.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "501449eee221af5cd6f2ddc2817ebc17390166d328a84af498884a27ecc8ac92"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.4/anacraft-v0.51.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "771ac81b7b203f2704ea3c4529f62d23317fc0125adf46e62640be0a0c6d3f92"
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
