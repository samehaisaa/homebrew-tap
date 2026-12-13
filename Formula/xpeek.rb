class Xpeek < Formula
  desc "Inspect, check, slice and diff ML checkpoints and datasets without Python"
  homepage "https://github.com/samehaisaa/xpeek"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.3.0/xpeek-aarch64-apple-darwin.tgz"
      sha256 "8db2ef2e4b5ed73386f9bcebba6862e6b9e88392a6db8d2644ef9756dd91f8d2"
    else
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.3.0/xpeek-x86_64-apple-darwin.tgz"
      sha256 "1e046aa96f9a865c276ab1e24092ad4085395f5df6066a1a0fc9e9f6fca94b6c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.3.0/xpeek-aarch64-unknown-linux-gnu.tgz"
      sha256 "48f22a8c7513ef8ccdf562279470939928cb2c9b5387babf6d0a11b253ff9be3"
    else
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.3.0/xpeek-x86_64-unknown-linux-gnu.tgz"
      sha256 "8997caf31096462d33c68ff60fdc29aafa55fe2eac2728c1d88939a5569c193e"
    end
  end

  def install
    bin.install "xpeek"
  end

  test do
    assert_match "xpeek #{version}", shell_output("#{bin}/xpeek --version")
  end
end
