class Songbird < Formula
  desc "Hands-on practice for AWS certifications, in the terminal"
  homepage "https://github.com/luiz0451/songbird"
  version "0.2.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/luiz0451/songbird/releases/download/v0.2.1/songbird-darwin-arm64.tar.gz"
      sha256 "757009f3b43674a24bce0b476cb1ec325c2bfb5f5148dd771989d66757ff42e0"
    end
    on_intel do
      url "https://github.com/luiz0451/songbird/releases/download/v0.2.1/songbird-darwin-x64.tar.gz"
      sha256 "403aa6a28b6e6abe7711d3e582d86e267459271db4d730460bd583b8d7413948"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/luiz0451/songbird/releases/download/v0.2.1/songbird-linux-arm64.tar.gz"
      sha256 "58ed434ba140619bbb23ce3dbba4befac1a8e0742f6de9f0947f5b1349ea0927"
    end
    on_intel do
      url "https://github.com/luiz0451/songbird/releases/download/v0.2.1/songbird-linux-x64.tar.gz"
      sha256 "787dfd343197bc1cc15366a65628eb153d1f9afb6d1b8b9000ea90f1e8124cd6"
    end
  end

  def install
    bin.install "songbird"
  end

  def caveats
    <<~EOS
      Songbird needs Docker, open, and the AWS CLI:
        brew install awscli
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/songbird --version")
  end
end
