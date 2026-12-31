class Jobctl < Formula
  desc "Coordinate local coding agents and Git worktrees from the terminal"
  homepage "https://github.com/cjs675/jobctl"
  version "0.3.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.3.0/jobctl-v0.3.0-macos-arm64.tar.gz"
      sha256 "78d6874ec3a0fac0fcf31fcc3c19b4fc427bd17b7862ed4f9d363e24e03a96e9"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.3.0/jobctl-v0.3.0-macos-x86_64.tar.gz"
      sha256 "ac85a262006ed70311be7a607d236e82d213a1208be867fea390a1a16ceade47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.3.0/jobctl-v0.3.0-linux-arm64.tar.gz"
      sha256 "d97e570b5bf03214749ec3740bb8424caf251ba16c9109e7608d8628fa0f7bd7"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.3.0/jobctl-v0.3.0-linux-x86_64.tar.gz"
      sha256 "8aa62e744229603863b76395777402348f803ef6e61adfdabc15afba32968f00"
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
