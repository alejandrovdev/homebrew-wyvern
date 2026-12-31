# frozen_string_literal: true

# Rendered from wyvern's packaging/wyvern.rb by its scripts/release.py at each release, with the
# release's tag and commit: change the template there, never this file in the tap.
class Wyvern < Formula
  desc "One command for coding agents: lanes, ready sessions, equipped projects and more"
  homepage "https://github.com/alejandrovdev/wyvern"
  url "https://github.com/alejandrovdev/wyvern.git",
      tag:      "v1.10.0",
      revision: "0802b147449e89bf18b2bd86726acfe2e71942e2"
  license "MIT"
  head "https://github.com/alejandrovdev/wyvern.git", branch: "main"

  depends_on "gh"
  depends_on "git"
  depends_on :macos
  depends_on "python@3.15"
  depends_on "tmux"

  def python
    formula_opt_bin("python@3.15")/"python3.15"
  end

  def install
    libexec.install "wyvern"
    # -I keeps the person's PYTHONPATH and site packages out, and nothing is exported. One command
    # only: the old tools' names become aliases at each cutover, by an opt-in step.
    (bin/"wyvern").write <<~SH
      #!/bin/sh
      exec "#{python}" -I -c 'import sys; sys.path.insert(0, sys.argv.pop(1)); from wyvern.cli import main; sys.exit(main(sys.argv[1:]))' "#{libexec}" "$@"
    SH
  end

  def caveats
    <<~EOS
      Set up once (it installs Wyvern's Claude Code plugin), then link each project from its folder:
        wyvern setup
        cd ~/path/to/project && wyvern init
      After each upgrade, run wyvern setup again; running sessions are told to reload.
      The merge lane and the pull request data need gh signed in:
        gh auth login
    EOS
  end

  test do
    assert_match(/^wyvern \d+\.\d+\.\d+$/, shell_output("#{bin}/wyvern --version"))
    ENV["HOME"] = testpath
    ENV["WYVERN_HOME"] = testpath/"wyvern"
    ENV["WYVERN_CONFIG"] = testpath/"config.toml"
    ENV["WYVERN_STATE_DIR"] = testpath/"state"
    assert_match "gargoyle.features", shell_output("#{bin}/wyvern config list")
  end
end
