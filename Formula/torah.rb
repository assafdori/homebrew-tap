class Torah < Formula
  desc "Torah TUI for terminal reading"
  homepage "https://github.com/assafdori/torah-cli"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/assafdori/torah-cli/releases/download/v0.1.2/torah-aarch64-apple-darwin.tar.gz"
      sha256 "06900149794e3f734b55a0a9dd56b7e6072ceb793848ecf2bb1239e5dbd8b34c"
    end
    on_intel do
      url "https://github.com/assafdori/torah-cli/releases/download/v0.1.2/torah-x86_64-apple-darwin.tar.gz"
      sha256 "fe6404cd4c9f32685beb1154dfa07827544023c6d7d8eb7d0524612bc9ee045b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/assafdori/torah-cli/releases/download/v0.1.2/torah-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b23f996f168b9252f5c5f944b2f3f650f24b2aafcdc8d88830c2afc56bf82de9"
    end
    on_intel do
      url "https://github.com/assafdori/torah-cli/releases/download/v0.1.2/torah-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6552ef830c80d7739b6f5b07813998b3eba80871d5b0275fcd6b82bd59179544"
    end
  end

  def install
    bin.install "torah"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/torah --help")
  end
end
