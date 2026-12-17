class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.91.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.91.1/cuenv-darwin-arm64"
      sha256 "defdb49ca86a883f56725232192d2a18c5dbf02f481f685cb8feb444ac927bac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.91.1/cuenv-linux-arm64"
      sha256 "277cd4fdcad455c3a8b4e72858b93eebc59a84a6c48b853c09a81d80d2e8f69e"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.91.1/cuenv-linux-x64"
      sha256 "da1aaf3307f3e33e5692cab92ac4f35e0cfc7620f77a6f453df73d12dba688f4"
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
