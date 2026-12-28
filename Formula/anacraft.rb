class Anacraft < Formula
  desc "Create, switch and monitor Google Analytics sites in one terminal window"
  homepage "https://anacraft.dev"
  version "0.53.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.53.0/anacraft-v0.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "7f335b4d07ce9e4177f87efc0007d52dcddb318bb6f0ccaebbafe3a8a6d3fdbc"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.53.0/anacraft-v0.53.0-x86_64-apple-darwin.tar.gz"
      sha256 "ef575b30573d4ab2e345be51f1acafffe586a3125671246eb6c800c0551f7903"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.53.0/anacraft-v0.53.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "be93e59d3cee2ba45714fafd1d26938d42498e6dbf8f74ccc2dc2b4c5f1fdb38"
    end
    on_intel do
      url "https://github.com/mehfuzh/anacraft/releases/download/v0.53.0/anacraft-v0.53.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c7a7d8ac7fe46e1ef11670c30fe3eb7d9567d4ef5eb6c0310d7d49a71673c5e0"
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
