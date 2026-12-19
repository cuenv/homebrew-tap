class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.94.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.94.0/cuenv-darwin-arm64"
      sha256 "905c6c2b051e49e41da7fc6392d7fd6ca5eac972a6c1650a86d9bba23ba50624"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.94.0/cuenv-linux-arm64"
      sha256 "17721fe4a41f5eb08cd8168b158f19b64f65ca7516ae7d9f6a6ecd3519e5ffe2"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.94.0/cuenv-linux-x64"
      sha256 "8549fb657a87e4f661c5b3cf926e778b77380c7b8ca55fbb9574d605e6a2fc83"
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
