class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.90.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.90.0/cuenv-darwin-arm64"
      sha256 "ea9623a1b8d8eff7ce7a2ccd34e350c624a8a9288b2dde4b16f03f56c5a3253e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.90.0/cuenv-linux-arm64"
      sha256 "333fe2a36b160102f980656a2fe4b696dfbc7fb806664e752362fa9acc0f4ec9"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.90.0/cuenv-linux-x64"
      sha256 "8717f1c49b1b988fe698feac5944c586f9b8000f4d2faa869852f989f012944c"
    end
  end

  def install
    binary = if OS.mac? && Hardware::CPU.arm?
      "cuenv-darwin-arm64"
    elsif OS.linux? && Hardware::CPU.intel?
      "cuenv-linux-x64"
    elsif OS.linux? && Hardware::CPU.arm?
      "cuenv-linux-arm64"
    else
      odie "Unsupported platform"
    end
    bin.install binary => "cuenv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cuenv --version")
  end
end
