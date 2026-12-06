class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.82.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.82.0/cuenv-darwin-arm64"
      sha256 "5fe9aa68304360ba8b816fc7f0caad98b89ab6f9a4393a1e91b769f226ad50a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.82.0/cuenv-linux-x64"
      sha256 "543d33032b1c86f4737e826159dc201780dabfaeab7d23bd023c94f014a304bd"
    end

    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.82.0/cuenv-linux-arm64"
      sha256 "9a41c24b658cd76e3f6c583fc8e9119f3b9e1dea301d575e63f0323d506bc83b"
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