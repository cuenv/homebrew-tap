class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.91.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.91.0/cuenv-darwin-arm64"
      sha256 "f98996c3aa79c02b39b8abbe239621f53583b4fe596e22861f395528644fbbeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.91.0/cuenv-linux-arm64"
      sha256 "5ebc312a0f7d14a578e8b6917745ddf7d7aa5b92c84ebdec1511028f6b8a89fb"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.91.0/cuenv-linux-x64"
      sha256 "a2062dfca8321b5d4f7dac0dfbf5b2971edfa016f46abf0b6476a05bad66aa1c"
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
