class Xpeek < Formula
  desc "Inspect, check, slice and diff ML checkpoints and datasets without Python"
  homepage "https://github.com/samehaisaa/xpeek"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.2.0/xpeek-aarch64-apple-darwin.tgz"
      sha256 "192a2f3a18a352e6b6f59c36e2dec279dc8330747f2dbb77bdb0226ad3864f43"
    else
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.2.0/xpeek-x86_64-apple-darwin.tgz"
      sha256 "d1e3a73dab16ccaefd2bae30d7fb805ec5f470960e2529114d921b81f9427766"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.2.0/xpeek-aarch64-unknown-linux-gnu.tgz"
      sha256 "7bacf90a26093e85605f409c017a9612df7ca3472f417b9820ffcc55b162c9c6"
    else
      url "https://github.com/samehaisaa/xpeek/releases/download/v0.2.0/xpeek-x86_64-unknown-linux-gnu.tgz"
      sha256 "8dd324c817c78a6725551c6cc80546064553be6de5a95a5fc5f34daf11e5547d"
    end
  end

  def install
    bin.install "xpeek"
  end

  test do
    assert_match "xpeek #{version}", shell_output("#{bin}/xpeek --version")
  end
end
