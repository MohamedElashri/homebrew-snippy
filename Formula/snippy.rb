class Snippy < Formula
  desc "Terminal client for the Snipo snippet manager"
  homepage "https://github.com/MohamedElashri/snipo"
  version "2.2.7"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.7/snippy_2.2.7_darwin_arm64.tar.gz"
      sha256 "f93264e0205ff80d381a6edc176084fcec7d2359be493da966ae4203cb26f5b0"
    end
    on_intel do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.7/snippy_2.2.7_darwin_amd64.tar.gz"
      sha256 "5ed04f9181ce24b93e9d825834c5f8b2ff034fbb495a11eb3d206b2eaff31e82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.7/snippy_2.2.7_linux_arm64.tar.gz"
      sha256 "fcafdf1837d636cc10362213366d258d0ce76d3b38b2bc6cfb3b01b5fc88f133"
    end
    on_intel do
      url "https://github.com/MohamedElashri/snipo/releases/download/v2.2.7/snippy_2.2.7_linux_amd64.tar.gz"
      sha256 "5432d7b0e7f01def02211b3c089250312e127a928d1ec670ca0114cdff644a79"
    end
  end

  def install
    bin.install "snippy"
  end

  test do
    assert_match "2.2.7", shell_output("#{bin}/snippy version")
  end
end
