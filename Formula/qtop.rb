class Qtop < Formula
  desc "Btop-like tiled system monitor TUI with live AI-agent sessions"
  homepage "https://github.com/mehfuzh/qtop"
  url "https://github.com/mehfuzh/qtop/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "2cec4ebe258ed22ddacf5684dd1332293d3dbe2417a377871413c838e33bd4d4"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", "--no-fund", "--no-audit"
    system "npm", "run", "build"
    system "npm", "prune", "--omit=dev"
    # keep package.json beside dist/: src/lib/version.ts reads it at runtime
    libexec.install Dir["*"]
    chmod 0755, libexec/"dist/index.js"
    bin.install_symlink libexec/"dist/index.js" => "qtop"
  end

  test do
    # qtop is a full-screen TUI (no --version flag in 0.2.0); launch it in a
    # pseudo-terminal and check for its startup line, then stop it.
    require "pty"
    output = +""
    PTY.spawn(bin/"qtop") do |r, _w, pid|
      begin
        r.each_line do |line|
          output << line
          break if output.include?("collecting stats")
        end
      rescue Errno::EIO
        # child exited before we finished reading
      end
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
    assert_match "collecting stats", output
  end
end
