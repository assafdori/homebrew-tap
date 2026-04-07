class Torah < Formula
  desc "Torah TUI for terminal reading"
  homepage "https://github.com/assafdori/torah-cli"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/assafdori/torah-cli/releases/download/v0.1.3/torah-aarch64-apple-darwin.tar.gz"
      sha256 "214ae161755d590f91b6b7f261994ab799b6ee7e779a90eae252f6aad7de37f8"
    end
    on_intel do
      url "https://github.com/assafdori/torah-cli/releases/download/v0.1.3/torah-x86_64-apple-darwin.tar.gz"
      sha256 "3063ed38b1201f0936b8975c5f09b8b34cce71d70a232a45fcbd397234b751f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/assafdori/torah-cli/releases/download/v0.1.3/torah-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "352ed9614c853245128cf97c8fcbb6ea4c6abbd4af8df33dec51bddf3d0a87ba"
    end
    on_intel do
      url "https://github.com/assafdori/torah-cli/releases/download/v0.1.3/torah-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e1eeb524063700dac9763b5d8f2c7a7ad438271d5af2b53d08387339270958f"
    end
  end

  def install
    bin.install "torah"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/torah --help")
  end
end
