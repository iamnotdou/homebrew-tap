class IssueRunner < Formula
  desc "One Claude Code session per GitHub issue, each in its own git worktree"
  homepage "https://github.com/iamnotdou/issue-runner"
  url "https://registry.npmjs.org/@iamnotdou/issue-runner/-/issue-runner-0.1.0.tgz"
  sha256 "708774cdf208da9a3359b3b4137ebfdaba068affecaedcca60d266e3a9f935d0"
  license "MIT"

  depends_on "bun"
  depends_on "gh"
  depends_on "tmux"

  def install
    libexec.install Dir["*"]
    cd libexec do
      system "bun", "install", "--production", "--ignore-scripts"
    end
    (bin/"issues").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("bun")}/bun" "#{libexec}/dist/cli.js" "$@"
    SH
  end

  def caveats
    <<~EOS
      issue-runner starts Claude Code sessions, so it also needs the `claude`
      command on your PATH, and `gh auth login` done once.

      Run `issues` inside a git checkout that has a GitHub remote.
    EOS
  end

  test do
    assert_match "usage: issues", shell_output("#{bin}/issues --help")
  end
end
