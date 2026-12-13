class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.89.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.89.0/cuenv-darwin-arm64"
      sha256 "e105a24b97d060cf0ade82024cb3e9dfc5d6039f551982a8ed5f9edf810b05e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.89.0/cuenv-linux-arm64"
      sha256 "227e63eaf28ba0e245e1b1bf0a9a3279632926496f106ed6cdf733376cd70213"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.89.0/cuenv-linux-x64"
      sha256 "f5fa749f39d1da773adff50c2adb46a2f7cf6e7f092df21db0fee10e76eafa45"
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
