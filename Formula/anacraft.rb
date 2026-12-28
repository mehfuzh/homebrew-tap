class Anacraft < Formula
  desc "Create, switch and monitor Google Analytics sites in one terminal window"
  homepage "https://anacraft.dev"
  version "0.52.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.52.0/anacraft-v0.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "b50566102ff434ecddb933b8380612799f53ce8a296bdcd3ac412698a42c287c"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.52.0/anacraft-v0.52.0-x86_64-apple-darwin.tar.gz"
      sha256 "1ea2eb7b857397cacd9155eee9d5ddb3bf3a3caac08148f26ea0aec8f83d1479"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.52.0/anacraft-v0.52.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a26c50fdafddc92be935770ae8a877f5bbb544b5fff43f10106efc12c5078783"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.52.0/anacraft-v0.52.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a54034680d09ff9c48a02407d0c5c6824b65e793554bb4be96ba64b83c41c698"
    end
  end

  def install
    bin.install "craft"
    bin.install_symlink "craft" => "anacraft"
  end

  def caveats
    <<~EOS
      Run `craft` to open the dashboard. Press s to sign in and pick a site,
      n to create one. `craft --help` lists the rest.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/craft --version")
  end
end
