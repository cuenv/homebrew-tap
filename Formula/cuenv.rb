class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.92.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.92.0/cuenv-darwin-arm64"
      sha256 "f8eac2b3dfb08d46ad963b93d2bb6e482313b1386de5409a337daaeb1098ad5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.92.0/cuenv-linux-arm64"
      sha256 "f3d8b2db68fd5de4c9dcbe98c94dd1a0c35ec915ad0720ad1144b7726831421a"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.92.0/cuenv-linux-x64"
      sha256 "75ec7bdedb33ca2cb76cc03f33f5ed8a68dd7b7cd5797a505d8fd3346a35f961"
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
