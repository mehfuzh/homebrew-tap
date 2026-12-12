class Anacraft < Formula
  desc "Google Analytics for marketers: Claude audits your site and watches what moves"
  homepage "https://anacraft.dev"
  version "0.51.5"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.5/anacraft-v0.51.5-aarch64-apple-darwin.tar.gz"
      sha256 "bc6efbec64c758358a8aeba3b9631cdd1bb1ae2760e3aa85e33178017e8d2546"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.5/anacraft-v0.51.5-x86_64-apple-darwin.tar.gz"
      sha256 "2941d1f5135463c6b165a750263356fddf994e1c38a27628f7f1069ca2fa2949"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.5/anacraft-v0.51.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa8327cf3975c280375e346ef51ec0f0dbc8b91482f3482a8cf582bd2352b956"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.5/anacraft-v0.51.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6210f2e2acc79161eb9ec2ca194ce0025e92d3a3805f7ae1407fbcdf354d49d4"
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
