class Anacraft < Formula
  desc "Google Analytics for marketers: Claude audits your site and watches what moves"
  homepage "https://anacraft.dev"
  version "0.51.6"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.6/anacraft-v0.51.6-aarch64-apple-darwin.tar.gz"
      sha256 "f83ae7de62edfce32b1b0646497403605704657243ef9153532476f1ad0eb2b6"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.6/anacraft-v0.51.6-x86_64-apple-darwin.tar.gz"
      sha256 "01ded375686ea71a90a78dec5e805212d51b8c53f6522bd5392a9fa1b8177004"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.6/anacraft-v0.51.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8bf1d5143b198b6d28116e30a19671e3d748660c45aa1b2dda5f95a22d5bc6fd"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.51.6/anacraft-v0.51.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b1bd1474349a05bff7deeba37a146d6f9125d9db88dc6f4449376fc207960c9d"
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
