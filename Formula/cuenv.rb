class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.92.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.92.1/cuenv-darwin-arm64"
      sha256 "cf4cbf6fc26f840fae4d463c38bf2dcd0e1b936d4c3ddd2a597579720948276b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.92.1/cuenv-linux-arm64"
      sha256 "e138cc3e003bc66c948380096dadb8c472f174243b9bb13682a2e177bded4780"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.92.1/cuenv-linux-x64"
      sha256 "042e14c48cc6dbda170da43155c6084b498b63a8514302bf9ec47fc7facb2106"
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
