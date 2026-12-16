class Codefind < Formula
  desc "Fast local code and docs search CLI in Rust, built on tree-sitter and bundled SQLite FTS5"
  homepage "https://github.com/juliocesar/codefind"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_darwin_arm64.tar.gz"
      sha256 "8269c98d05cc85b2dbe17b3d023597968a18e658af3dacb6fc93dd2e0c4cb6f9"
    end
    on_intel do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_darwin_amd64.tar.gz"
      sha256 "400251512ffd67f5a2138664b60109d8c5efe0cf254f573eba6ed19e092aa0b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_linux_arm64.tar.gz"
      sha256 "78588d3d269d1927a0a067b7592ba9d8fb805c222f9efebe5523e0f96117b42e"
    end
    on_intel do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_linux_amd64.tar.gz"
      sha256 "bbd15cb848fd187ae4fa3544b3e17f107ce2e86e5b92bbfca80210869457f1c7"
    end
  end

  def install
    bin.install "codefind"
  end

  test do
    assert_match "codefind #{version}", shell_output("#{bin}/codefind --version")
  end
end
