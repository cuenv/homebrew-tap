class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.87.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.87.0/cuenv-darwin-arm64"
      sha256 "959b9d9111f5e70dc90a794236797d91532c755132a1c8313d1afaf8c6604e7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.87.0/cuenv-linux-arm64"
      sha256 "101dc94e1c9ecf036ec9fc0391c830ed94443e97955f00ee6912d609425ca61d"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.87.0/cuenv-linux-x64"
      sha256 "8fc8aac3b6b4f15fa3bca282950ec4f7e105f7e83b7eba3647d28e271cc74abf"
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
