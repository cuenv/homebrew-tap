class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.83.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.83.0/cuenv-darwin-arm64"
      sha256 "39108ff521a1f8beede824dfa2e7bd9ce120bfee5d3ae1305714f1942b376d90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.83.0/cuenv-linux-arm64"
      sha256 "91e93a282bfc4c3d6dc95a47154d67211f31ee2bff1cc99a3fbbfa8bca2e5ee3"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.83.0/cuenv-linux-x64"
      sha256 "19e67a5c21402cfb5b7ad54a7ef51d64ceee8c3e66db9f0c29cda2636b8d9663"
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
