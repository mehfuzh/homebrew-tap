class Anacraft < Formula
  desc "Google Analytics for marketers: Claude audits your site and watches what moves"
  homepage "https://anacraft.dev"
  version "0.51.3"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.3/anacraft-v0.51.3-aarch64-apple-darwin.tar.gz"
      sha256 "16238cd5977a9a1cf945d9e4ed9c45df2abc0fa9d02e01be40a3348a2fd871a0"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.3/anacraft-v0.51.3-x86_64-apple-darwin.tar.gz"
      sha256 "a2c96ca8c57dc34885ee92299c244cbfd604b9b8a0e3e5d1368feaa59239d458"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.3/anacraft-v0.51.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4bad51ee2165a8be3112ee8f2f0ee88c2313c70f9be4109b6329b4930368fb2c"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.3/anacraft-v0.51.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "efe41a4f66848602fce051b99f34ee5a7788550ca930a34bff4920b97a0f3f7e"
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
