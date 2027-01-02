# frozen_string_literal: true

class Ssd < Formula
  desc "Agentless remote deployment tool for Docker Compose stacks"
  homepage "https://github.com/byteink/ssd"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/byteink/ssd/releases/download/v0.28.0/ssd_Darwin_x86_64.tar.gz"
      sha256 "764533ddb649d75a0ee3fd251043b44dc286387289dcfeaf61913e4903d25892"
    end
    on_arm do
      url "https://github.com/byteink/ssd/releases/download/v0.28.0/ssd_Darwin_arm64.tar.gz"
      sha256 "605fe69214a9fc994fc50ba0bd9d23f8c6953cf49d532bc27282bd6515f8cb67"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/byteink/ssd/releases/download/v0.28.0/ssd_Linux_x86_64.tar.gz"
      sha256 "9bc37b8153fba9f0f90b853534a5212d05a15a984704dad82a7ddc25f3e853a5"
    end
    on_arm do
      url "https://github.com/byteink/ssd/releases/download/v0.28.0/ssd_Linux_arm64.tar.gz"
      sha256 "b476e8f4bcf5417d9a98e7b1419074548c7abe0afdc14af0f2288c1d3b613b53"
    end
  end

  def install
    bin.install "ssd"
    (share/"ssd").install "skill"
  end

  test do
    system "#{bin}/ssd", "version"
  end
end
