# Canonical Homebrew formula template for aish.
#
# This file is the source of truth. The release workflow renders it (filling in
# the version and per-platform SHA256s) and pushes the result to
# byteink/homebrew-tap as Formula/aish.rb. The placeholders below are replaced
# by scripts/render-formula.ts; do not hand-edit them.
class Aish < Formula
  desc "AI shell assistant that turns natural language into shell commands"
  homepage "https://github.com/byteink/aish"
  version "0.3.6"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/byteink/aish/releases/download/v0.3.6/aish_Darwin_arm64.tar.gz"
      sha256 "d037d6bb35a8f190a735ff9183d9aab052c68f2983e79add660e6d2d32e9fcce"
    end
    on_intel do
      url "https://github.com/byteink/aish/releases/download/v0.3.6/aish_Darwin_x86_64.tar.gz"
      sha256 "fc73e40dd2d92fdd8ad97095f3979ab713b23a086cdbd6faffb553d6e5a74092"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/byteink/aish/releases/download/v0.3.6/aish_Linux_x86_64.tar.gz"
      sha256 "e30d97ce5643d6ddd634abcc76f95079eea4c636095d473ad9491b975173a6e2"
    end
  end

  def install
    bin.install "ai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai --version")
  end
end
