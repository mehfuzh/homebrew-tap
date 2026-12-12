class Anacraft < Formula
  desc "Google Analytics for marketers: Claude audits your site and watches what moves"
  homepage "https://anacraft.dev"
  version "0.51.2"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.2/anacraft-v0.51.2-aarch64-apple-darwin.tar.gz"
      sha256 "fa519a3656637b7726b5c608359fd270158a6279d97c2c287143c7d9853352a1"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.2/anacraft-v0.51.2-x86_64-apple-darwin.tar.gz"
      sha256 "779bcacde2dae0fe201d7d52a23d33967ae3bf6a1635d7257e8fb49e604255b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.2/anacraft-v0.51.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e2590a89854d65cefa37876bef5c9b47ce573b6e7c0b4cdd4ca8e9faf81c7f2d"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.2/anacraft-v0.51.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "354868c1bb64d0e41e831ec437813bc4ebb913665b09c7b7223f4a06a5d6eed3"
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
