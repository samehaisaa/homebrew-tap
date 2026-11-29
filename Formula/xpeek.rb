class Xpeek < Formula
  desc "Inspect, check, slice and diff ML checkpoints and datasets without Python"
  homepage "https://github.com/samehaisaa/xpeek"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.1.0/xpeek-aarch64-apple-darwin.tgz"
      sha256 "575953782a89437130ad294f1613a73f40160a847a6dc79ad3024a11c7b549a2"
    else
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.1.0/xpeek-x86_64-apple-darwin.tgz"
      sha256 "8c61d8d216628c486ce4274fe474de8b32fa1fd55cab314c5a8637d87b4fb440"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.1.0/xpeek-aarch64-unknown-linux-gnu.tgz"
      sha256 "7b071058a928cf5ac145ba5028a2f7aa7e5d3fd6d237557b7deca676f11c0f86"
    else
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.1.0/xpeek-x86_64-unknown-linux-gnu.tgz"
      sha256 "3e4fec8efdc2e5a280638d08fa658fd61842997466f36b58a9609f284f9ee083"
    end
  end

  def install
    bin.install "xpeek"
  end

  test do
    assert_match "xpeek #{version}", shell_output("#{bin}/xpeek --version")
  end
end
