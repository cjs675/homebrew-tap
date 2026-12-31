class Jobctl < Formula
  desc "Coordinate local coding agents and Git worktrees from the terminal"
  homepage "https://github.com/cjs675/jobctl"
  version "0.5.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.5.0/jobctl-v0.5.0-macos-arm64.tar.gz"
      sha256 "53d0cb4763c2e6f884386a82d2d521af74ced82a88670e4db70628ccbebbdae6"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.5.0/jobctl-v0.5.0-macos-x86_64.tar.gz"
      sha256 "82ba2564d8f2de1bfebd4eb4d44ebf1cd711ee991d9f9a5598bcad02905c7295"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cjs675/jobctl/releases/download/v0.5.0/jobctl-v0.5.0-linux-arm64.tar.gz"
      sha256 "57a6566a8ba4085253d461efd84666fdedee327dc76ca0c2341494e5393320a4"
    end

    on_intel do
      url "https://github.com/cjs675/jobctl/releases/download/v0.5.0/jobctl-v0.5.0-linux-x86_64.tar.gz"
      sha256 "4fa406c8ca76d0b096f34eb1b51f072c63d150706e0db9ed2c1b388636efd1f3"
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
