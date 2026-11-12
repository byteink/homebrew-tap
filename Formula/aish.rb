# Canonical Homebrew formula template for aish.
#
# This file is the source of truth. The release workflow renders it (filling in
# the version and per-platform SHA256s) and pushes the result to
# byteink/homebrew-tap as Formula/aish.rb. The placeholders below are replaced
# by scripts/render-formula.ts; do not hand-edit them.
class Aish < Formula
  desc "AI shell assistant that turns natural language into shell commands"
  homepage "https://github.com/byteink/aish"
  version "0.3.5"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/byteink/aish/releases/download/v0.3.5/aish_Darwin_arm64.tar.gz"
      sha256 "d0d54858c42c6568acf5c84beb89450fbf7519819e445b543512e011b921bdf6"
    end
    on_intel do
      url "https://github.com/byteink/aish/releases/download/v0.3.5/aish_Darwin_x86_64.tar.gz"
      sha256 "b614c55abf8cfdbc9b22285fca75479a435886afa2c11a8862843a6b2cb6f1ee"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/byteink/aish/releases/download/v0.3.5/aish_Linux_x86_64.tar.gz"
      sha256 "484b161ccbc34281d0a69059e4fa0a8a46f7c32fca50194541a0eb415c4e293e"
    end
  end

  def install
    bin.install "ai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai --version")
  end
end
