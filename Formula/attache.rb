# typed: strict
# frozen_string_literal: true

# Attaché for Homebrew: the TUI and attache-host in one package (issue #53).
#
#   bin/attache-tui           the command people run
#   bin/attache-host          the same version; the TUI uses this one on
#                             this machine and copies nothing into ~/.local/bin
#   share/attache/dist/       attache-host for every platform, which the TUI
#                             installs on remote hosts over ssh
#
# Both binaries are built from the tagged source. The remote-host builds
# are cross-compiled (musl Linux, both Mac architectures), which Homebrew's
# Rust cannot do, so they come from the release asset CI publishes for the
# same tag. attache-web is not part of the package (the owner, 2026-12-09).
#
# Updated by hand for each Attaché release: BUILDING.md in the Attache
# repository ("Packaging (Homebrew)") says what to change.
class Attache < Formula
  desc "Terminal client for tmux on every host, with each pane's AI agent"
  homepage "https://github.com/XueshiQiao/Attache"
  url "https://github.com/XueshiQiao/Attache/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "db7ea7f71c548291d11774e6767fbd47982ad9607579a53386e6146a3b0b72d0"
  license "MIT"
  head "https://github.com/XueshiQiao/Attache.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos
  depends_on "tmux"

  resource "dist" do
    url "https://github.com/XueshiQiao/Attache/releases/download/v2.1.0/attache-host-dist-0.5.2.tar.gz"
    sha256 "840105e73763950da5489fe46efd969e3320a21a9027b8cce9072718e158ff67"
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "host")
    system "cargo", "install", *std_cargo_args(path: "tui")
    resource("dist").stage { (share/"attache/dist").install Dir["*"] }
  end

  def caveats
    <<~EOS
      Settings are in ~/.config/attache/config.toml; what the programs make
      for themselves is under ~/.local/state/attache/.
    EOS
  end

  test do
    assert_match "\"protocol\"", shell_output("#{bin}/attache-host version")
    assert_path_exists share/"attache/dist/version.txt"
  end
end
