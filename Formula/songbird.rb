class Songbird < Formula
  desc "Hands-on practice for AWS certifications, in the terminal"
  homepage "https://github.com/luiz0451/songbird"
  version "0.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/luiz0451/songbird/releases/download/v0.1.0/songbird-darwin-arm64.tar.gz"
      sha256 "5510fb3281db68ed0f724e1b8d05aa3033412abcd3a117bfaf7612ed1358be5c"
    end
    on_intel do
      url "https://github.com/luiz0451/songbird/releases/download/v0.1.0/songbird-darwin-x64.tar.gz"
      sha256 "c5a1ccd1ca15aa1698c1b2595e323e5012ef8345c1e3298f997c7dc6608d4d97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/luiz0451/songbird/releases/download/v0.1.0/songbird-linux-arm64.tar.gz"
      sha256 "8443b4ade9a5f450d3fdd45e1ecc0ca48f1df1eca68e7ec6fead04bd66731a91"
    end
    on_intel do
      url "https://github.com/luiz0451/songbird/releases/download/v0.1.0/songbird-linux-x64.tar.gz"
      sha256 "18dbc09bab4173333149607a8132e9c87bccda2a6296f777e7e9d1431ad3120c"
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
