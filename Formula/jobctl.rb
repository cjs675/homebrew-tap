class Jobctl < Formula
  desc "Coordinate local coding agents and Git worktrees from the terminal"
  homepage "https://github.com/cjs675/jobctl"
  version "0.2.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.2.0/jobctl-v0.2.0-macos-arm64.tar.gz"
      sha256 "795c3ee39c22bde2061f3f4a904ee4168f2d81c6a3a8ec09ca30761c192c39cb"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.2.0/jobctl-v0.2.0-macos-x86_64.tar.gz"
      sha256 "601d69e7de2bb9d1ce4ba1da2f7eeef39af04978b4600baf71db37d955336e95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.2.0/jobctl-v0.2.0-linux-arm64.tar.gz"
      sha256 "6c02c26efe0a8b2b93792d0795a85d1c89d22caa4e51de0feed2733e2531b5ef"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.2.0/jobctl-v0.2.0-linux-x86_64.tar.gz"
      sha256 "3838cfe23ec3a53d6bc0ecf00c5939351b5b549894f04817b6e52566ea242641"
    end
  end

  def install
    bin.install "jobctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jobctl --version")
    Dir.mktmpdir("jobctl", "/tmp") do |home|
      ENV["JOBCTL_HOME"] = home
      begin
        assert_equal [], JSON.parse(shell_output("#{bin}/jobctl board --json"))
        assert_equal "running", JSON.parse(shell_output("#{bin}/jobctl daemon status --json"))["status"]
      ensure
        system bin/"jobctl", "daemon", "stop"
      end
    end
  end
end
