class Picname < Formula
  desc "Rename photos and videos by capture date, make and model"
  homepage "https://github.com/diopterme/picname"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/diopterme/picname/releases/download/v0.1.0/picname-macos-apple-silicon.tar.gz"
      sha256 "53e1a2f75572d925f842140b846dc24374986bcdbb5b4f1ee6ef4ff6d894699a"
    end
    on_intel do
      url "https://github.com/diopterme/picname/releases/download/v0.1.0/picname-macos-intel.tar.gz"
      sha256 "a5f1c2c6e7718aaeb83e58cdcfe18c48f6cf198bc4069b33ce1ddcadd0b685fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diopterme/picname/releases/download/v0.1.0/picname-linux-arm64.tar.gz"
      sha256 "c29a58b873d5819a6d5c0df4f3760e9bd78576eecad0328df04f931fa3ba23d1"
    end
    on_intel do
      url "https://github.com/diopterme/picname/releases/download/v0.1.0/picname-linux-x64.tar.gz"
      sha256 "d176f3260d20e342ed6244b305975acb70a6d8758e05777928d0233cb277d172"
    end
  end

  def install
    bin.install "picname"
    zsh_completion.install "completions/_picname"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/picname --version")
  end
end
