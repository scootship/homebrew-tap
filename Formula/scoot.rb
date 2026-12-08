class Scoot < Formula
  desc "Fast, <1 MB pure-static local AI agent CLI & TUI in pure Zig"
  homepage "https://github.com/scootship/scoot"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scootship/scoot/releases/download/v0.10.0/scoot-v0.10.0-macos-arm64.tar.gz"
      sha256 "75cf8fc78e285ec8329a8cf0d170d3e5633a96fb18e1a2601dffb3377d7a40b6"
    else
      url "https://github.com/scootship/scoot/releases/download/v0.10.0/scoot-v0.10.0-macos-amd64.tar.gz"
      sha256 "db33d24273ab66891fcac8922fa78f9830358935705c6440cce59119dfba689d"
    end
  end

  def install
    bin.install "scoot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scoot --version")
  end
end
