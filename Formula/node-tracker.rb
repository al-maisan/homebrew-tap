class NodeTracker < Formula
  desc "Telegram alerts when a Bitcoin node falls behind the chain tip"
  homepage "https://github.com/al-maisan/node-tracker"
  version "1.6.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.6.0/node-tracker_1.6.0_darwin_arm64.tar.gz"
      sha256 "20e5904c86f93ad8ec8c17d8e659ef79b1c22cf4310858337a4dd1ab98f1ccd7"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.6.0/node-tracker_1.6.0_darwin_amd64.tar.gz"
      sha256 "6ed5d3c3b8d2259477bfb303eae8ec6c93481ebb499046e924da82bc1bdacbd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.6.0/node-tracker_1.6.0_linux_arm64.tar.gz"
      sha256 "c903c0f932fe8a3201cc8f51f83e58dcc11444450fc4b09e2bd2275b0b0d0f01"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.6.0/node-tracker_1.6.0_linux_amd64.tar.gz"
      sha256 "1f19feb868264f43cbaa0d8969312e6f6ea9afd3f99b089e3330d3966cf7f962"
    end
  end

  def install
    bin.install "node-tracker"
    man1.install "node-tracker.1"
    doc.install "README.md", "assets", "docs"
    pkgshare.install "deploy", "examples"
  end

  # brew services start node-tracker: launchd on macOS, a systemd user
  # service on Linux. node-tracker logs to stderr.
  service do
    run [opt_bin/"node-tracker", "run"]
    keep_alive true
    log_path var/"log/node-tracker.log"
    error_log_path var/"log/node-tracker.log"
  end

  test do
    assert_match "node-tracker v#{version} (", shell_output("#{bin}/node-tracker version")
  end
end
