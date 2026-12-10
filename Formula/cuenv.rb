class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.88.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.88.1/cuenv-darwin-arm64"
      sha256 "6387cbc022a43f79d3c74569187349a1fb6e1ec32802bde4fc8318c078fbae5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.88.1/cuenv-linux-arm64"
      sha256 "bea86b6410494761170da039e2b646f41711e9bbbb4165a0bc8bb0ce85a9ffd5"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.88.1/cuenv-linux-x64"
      sha256 "c3cf95b9957b074b6592a90ac0faf8666a2a5b6d5236837266b3b312047218b4"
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
