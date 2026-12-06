class Snippy < Formula
  desc "Terminal client for the Snipo snippet manager"
  homepage "https://github.com/MohamedElashri/snipo"
  version "2.2.8"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.8/snippy_2.2.8_darwin_arm64.tar.gz"
      sha256 "8bb6f612ab3cfaf7272fdd35ef751e0141839de824e6276eb00c264dec540410"
    end
    on_intel do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.8/snippy_2.2.8_darwin_amd64.tar.gz"
      sha256 "f70712f88b2f98f9313a22641ccef30107e269a356cc58295499d3c402eba39b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.8/snippy_2.2.8_linux_arm64.tar.gz"
      sha256 "87e8cdcf9b50425204019e341d007ec22a35ace222b5b6633d6ce09f5106424e"
    end
    on_intel do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.8/snippy_2.2.8_linux_amd64.tar.gz"
      sha256 "f5ce85a4383698eca00356047cba933d29fa091cd6ea60e3a408e639ef3fa0bb"
    end
  end

  def install
    bin.install "snippy"
  end

  test do
    assert_match "2.2.8", shell_output("#{bin}/snippy version")
  end
end
