class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.85.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.85.0/cuenv-darwin-arm64"
      sha256 "7e4c7da04105a420c4e8e8815af745a98f048b439d55246c0ea0cda897170c1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.85.0/cuenv-linux-arm64"
      sha256 "c6d0e698761a5f6721e24da041250f82b57d33d00b8e84e1f550c1b260fb979f"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.85.0/cuenv-linux-x64"
      sha256 "29962c11c410c7b5206401257124dda7a0681ddc2b88490536abec3f8e002a2b"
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
