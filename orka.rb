class Orka < Formula
  desc "Terminal kanban board for orchestrating AI coding agents"
  homepage "https://github.com/agrajgarg1526/orka"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/agrajgarg1526/orka/releases/download/v0.1.0/orka_darwin_amd64.tar.gz"
      sha256 "0a87b3ea47b84cd93c0daa9f2550eff8d29e993ec0953492318fb04946195bb3"
    end
    on_arm do
      url "https://github.com/agrajgarg1526/orka/releases/download/v0.1.0/orka_darwin_arm64.tar.gz"
      sha256 "d165154627e57d61a0a7a3bf007047b2fb3f03072e94f6501216a254c49a167f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/agrajgarg1526/orka/releases/download/v0.1.0/orka_linux_amd64.tar.gz"
      sha256 "51eef2e96ffe6e37035e9b1936f8a05ae3605ffd1b62d2cbed85b7e576fb0a59"
    end
    on_arm do
      url "https://github.com/agrajgarg1526/orka/releases/download/v0.1.0/orka_linux_arm64.tar.gz"
      sha256 "ceefee643ff792d03984f2020f120a26ea5178ce03af943adae54f95c373b24b"
    end
  end

  def install
    bin.install "orka"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orka --version 2>&1", 1)
  end
end
