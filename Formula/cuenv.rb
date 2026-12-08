class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.86.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.86.0/cuenv-darwin-arm64"
      sha256 "216d47ba2d3e120af90decc5deadeedd4c59dc47762a150ebbc53fd990e5180e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.86.0/cuenv-linux-arm64"
      sha256 "bc2b0813ef891ce90755556c6c1885b9b2114a2d7b1ae6e8bcb9844f8630fcf0"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.86.0/cuenv-linux-x64"
      sha256 "e4e22e8c5bbca8a970660f2ca93e01347b0b9b898924755cf921679c245c675a"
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
