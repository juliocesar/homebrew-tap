class Codefind < Formula
  desc "Fast local code and docs search CLI in Rust, built on tree-sitter and bundled SQLite FTS5"
  homepage "https://github.com/juliocesar/codefind"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_darwin_arm64.tar.gz"
      sha256 "ff18260b4dee7b9f8dd276b7c785389a2599541d40636c907e0fa7ed3665aa5e"
    end
    on_intel do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_darwin_amd64.tar.gz"
      sha256 "1b9d6cce41a5cb4c8b10045e824813c016adf3d914a0dfdbd89577e0fe19a941"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_linux_arm64.tar.gz"
      sha256 "48b4eb0b0958ac62dc33873b82ee7c6168291776e62d4b3e317368de483a82b7"
    end
    on_intel do
      url "https://github.com/juliocesar/codefind/releases/download/v#{version}/codefind_linux_amd64.tar.gz"
      sha256 "4cf9efe11da277d05b6e9c533dcc97483549bae29cd43a6e0b0aeb2699ca06c4"
    end
  end

  def install
    bin.install "codefind"
  end

  test do
    assert_match "codefind #{version}", shell_output("#{bin}/codefind --version")
  end
end
