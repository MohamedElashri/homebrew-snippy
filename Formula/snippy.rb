class Snippy < Formula
  desc "Terminal client for the Snipo snippet manager"
  homepage "https://github.com/MohamedElashri/snipo"
  version "2.2.6"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.6/snippy_2.2.6_darwin_arm64.tar.gz"
      sha256 "c52abdd4c2a5de531d1a99118a62b37808a2b3fd6b6bd8f58a4f96b70b6512b5"
    end
    on_intel do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.6/snippy_2.2.6_darwin_amd64.tar.gz"
      sha256 "5c18b58477652e4d7f2bad78e949d4b8ccb1115b96152a423d09f70561bb91e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.6/snippy_2.2.6_linux_arm64.tar.gz"
      sha256 "2ccedef4580503d56ea62bb1f9d5d5c06a77ac8fe35af666fa9d35e06f699833"
    end
    on_intel do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.6/snippy_2.2.6_linux_amd64.tar.gz"
      sha256 "8595d44c14dc0c8c59b9ebfc1b56a7cbeede1adb9f930762b4bd0a48484eec3e"
    end
  end

  def install
    bin.install "snippy"
  end

  test do
    assert_match "2.2.6", shell_output("#{bin}/snippy version")
  end
end
