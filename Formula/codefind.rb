class Codefind < Formula
  desc "Fast local code and docs search CLI in Rust, built on tree-sitter and bundled SQLite FTS5"
  homepage "https://github.com/juliocesar/codefind"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_darwin_arm64.tar.gz"
      sha256 "d877a6712c195751c9a8bfe4d5bd1b98f88b7d126ffae403b3c89f9597f4cebc"
    end
    on_intel do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_darwin_amd64.tar.gz"
      sha256 "d172dcc8366fd6390391ce59add30fca67aba0242daf1b6b43d00ea9e0ba1a13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_linux_arm64.tar.gz"
      sha256 "9767e5e88f17369271e9dc54b8f502088355c3657d19c6999375cf2264ce181d"
    end
    on_intel do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_linux_amd64.tar.gz"
      sha256 "0d64ea3ef19f589f0ff0f2e159407c5fd1cd81341d0c804f409a244e478c330e"
    end
  end

  def install
    bin.install "codefind"
  end

  test do
    assert_match "codefind #{version}", shell_output("#{bin}/codefind --version")
  end
end
