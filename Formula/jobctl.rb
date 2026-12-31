class Jobctl < Formula
  desc "Coordinate local coding agents and Git worktrees from the terminal"
  homepage "https://github.com/cjs675/jobctl"
  version "0.4.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.4.0/jobctl-v0.4.0-macos-arm64.tar.gz"
      sha256 "df03940c453a78ec80528b9c80ee59974f3a67324559252aae2422fd1e9d0814"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.4.0/jobctl-v0.4.0-macos-x86_64.tar.gz"
      sha256 "96f94d8b263e3c3a929a65f89da4d2df7dfdeff7f41821432032abf4e9893782"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.4.0/jobctl-v0.4.0-linux-arm64.tar.gz"
      sha256 "f50cd966fb387dea7931f5cf764581be6a6d99310f3d0bcdd8e3239c58115648"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.4.0/jobctl-v0.4.0-linux-x86_64.tar.gz"
      sha256 "b90700bc22bf07248df07e274c0092e4041e1be957a13948627857d42c2395b1"
    end
  end

  def install
    bin.install "jobctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jobctl --version")
    ENV["JOBCTL_HOME"] = testpath/".jobctl"
    system bin/"jobctl", "theme", "terminal"
    assert_equal "Terminal", JSON.parse(shell_output("#{bin}/jobctl theme --json"))["theme"]
  end
end
