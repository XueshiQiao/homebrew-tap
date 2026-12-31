# typed: strict
# frozen_string_literal: true

# Attaché for Homebrew: the TUI and attache-host in one package (issue #53).
#
#   bin/attache-tui           the command people run
#   bin/attache-host          the same release's; the TUI uses this one on
#                             this machine and copies nothing into ~/.local/bin
#   share/attache/dist/       attache-host for the machines the TUI connects
#                             to, which it installs there over ssh
#
# Nothing is built here: CI builds all of it (packaging/build-release.sh) and
# this downloads the one archive. attache-web is not part of the package (the
# owner, 2026-12-09), nor is Linux for now (2026-12-31).
#
# To release: BUILDING.md, "Releasing".
class Attache < Formula
  desc "Terminal client for tmux on every host, with each pane's AI agent"
  homepage "https://github.com/XueshiQiao/Attache"
  url "https://github.com/XueshiQiao/Attache/releases/download/v2.2.0/attache-2.2.0-macos.tar.gz"
  sha256 "cca8d4c3b2a607a3df952c45172829a7faad7cdad0ce4b26ed1fc592f75e16ed"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  def install
    build = "darwin-#{Hardware::CPU.arm? ? "arm64" : "x86_64"}"
    bin.install "tui/#{build}/attache-tui"
    cp "dist/#{build}/attache-host", "attache-host"
    bin.install "attache-host"
    (share/"attache/dist").install Dir["dist/*"]
  end

  def caveats
    <<~EOS
      Settings are in ~/.config/attache/config.toml; what the programs make
      for themselves is under ~/.local/state/attache/.
    EOS
  end

  test do
    assert_match "\"protocol\"", shell_output("#{bin}/attache-host version")
    assert_path_exists bin/"attache-tui"
    assert_path_exists share/"attache/dist/version.txt"
  end
end
