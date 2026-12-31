class Jobctl < Formula
  desc "Coordinate local coding agents and Git worktrees from the terminal"
  homepage "https://github.com/cjs675/jobctl"
  version "0.2.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.2.0/jobctl-v0.2.0-macos-arm64.tar.gz"
      sha256 "33ef3eac4c9c8b5530b2c4ac6b655f6c54e109791ff898ee3bbf3ff48059c07b"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.2.0/jobctl-v0.2.0-macos-x86_64.tar.gz"
      sha256 "83d3620b26241570604a44bf19cd981cad4517993b79c73049a220ffc8e390c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.2.0/jobctl-v0.2.0-linux-arm64.tar.gz"
      sha256 "c3e84c0650648414bf7363d5e12e4851810413d870fdcfe062e8464aa290ba71"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.2.0/jobctl-v0.2.0-linux-x86_64.tar.gz"
      sha256 "8dace566c1812b50c346ad000f8c2e111a6797c9efdcbe9ceeefd7bd8a7391ca"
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
