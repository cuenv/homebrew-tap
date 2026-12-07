class Cuenv < Formula
  desc "Modern application build toolchain with typed environments and CUE-powered task orchestration"
  homepage "https://github.com/cuenv/cuenv"
  version "0.84.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.84.0/cuenv-darwin-arm64"
      sha256 "abaeccaa35a487654627f664ff4d2bc30d85667f5751dc811383a5e09067a7cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cuenv/cuenv/releases/download/0.84.0/cuenv-linux-arm64"
      sha256 "80b3521fdb20fad38ae3a19b1c90b92f7360b57490ceec7cb8c602012a8dc6a4"
    end
    on_intel do
      url "https://github.com/cuenv/cuenv/releases/download/0.84.0/cuenv-linux-x64"
      sha256 "67780db53a206594d87a6fb9139f5822f03c4a87b9451db1e1a6c86b177726a0"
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
