class Anacraft < Formula
  desc "Google Analytics for marketers: Claude audits your site and watches what moves"
  homepage "https://anacraft.dev"
  version "0.51.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.0/anacraft-v0.51.0-aarch64-apple-darwin.tar.gz"
      sha256 "d82c626a296bcda21f04e5df26608a1cc03b5ef27db742db54db37a25ea682b3"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.0/anacraft-v0.51.0-x86_64-apple-darwin.tar.gz"
      sha256 "7ec678ccafb3dc749b3c02b4e0801a65c8fcecf175817403fd24fd71055d8e37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.0/anacraft-v0.51.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "87399d396b70e7591a1274970921a184cc4accd9e434ca2731f4f33c067cc376"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.0/anacraft-v0.51.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ec106dfbfbbbda502af87daa5a053e058f5bdca006cb365a8a393bf0e12da5d4"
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
