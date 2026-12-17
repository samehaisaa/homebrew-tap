class Xpeek < Formula
  desc "Inspect, check, slice and diff ML checkpoints and datasets without Python"
  homepage "https://github.com/samehaisaa/xpeek"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.3.1/xpeek-aarch64-apple-darwin.tgz"
      sha256 "246d0d215c9c18bc19b85bacb70a0b96d7c4343eedf020b64466988e31a3fd10"
    else
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.3.1/xpeek-x86_64-apple-darwin.tgz"
      sha256 "0b850ae625d691a77701e90da63453a0d6979c13ffc9dde5c54f7ab734e3a228"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.3.1/xpeek-aarch64-unknown-linux-gnu.tgz"
      sha256 "cc1979c4d3d60f8308425e964c000f1af004fbe5e89973a14948d027d862943a"
    else
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.3.1/xpeek-x86_64-unknown-linux-gnu.tgz"
      sha256 "c60e0274a3c276319e926886e2068448e97412dabaaebd4043e67f13756511d6"
    end
  end

  def install
    bin.install "xpeek"
  end

  test do
    assert_match "xpeek #{version}", shell_output("#{bin}/xpeek --version")
  end
end
