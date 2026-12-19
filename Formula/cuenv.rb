class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.93.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.93.0/cuenv-darwin-arm64"
      sha256 "b0ebe87517b13567cee4197a95c48819657999a6d561003d6e8b3322967391b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.93.0/cuenv-linux-arm64"
      sha256 "21c939cc922fedb48ea2ae96b82d212ea5c97e61110c0f713ea4e9eb273e41da"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.93.0/cuenv-linux-x64"
      sha256 "8deb0b3e640e150747e19b4d6a1f4d4d321caf9dfd415709dc7721b24d489a78"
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
