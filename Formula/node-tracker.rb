class NodeTracker < Formula
  desc "Telegram alerts when a Bitcoin node falls behind the chain tip"
  homepage "https://github.com/al-maisan/node-tracker"
  version "1.7.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.7.0/node-tracker_1.7.0_darwin_arm64.tar.gz"
      sha256 "2b4cc52c01d9f9660c956024b362e5ef1761b680ffb3312bbfc8d7f7ee15f845"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.7.0/node-tracker_1.7.0_darwin_amd64.tar.gz"
      sha256 "bad9ee9bd5f0ec8b7ca7c02ac54de8ad30646646278a3b923d6be7a160004114"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.7.0/node-tracker_1.7.0_linux_arm64.tar.gz"
      sha256 "4dee7c8c9acd582e5d539fea2c9c02969137f3c3abf153001dc0014a259618ca"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.7.0/node-tracker_1.7.0_linux_amd64.tar.gz"
      sha256 "a180ff5273b3ebe94ef3cae8a7977730dd70df52e5da2ef305a752098adf3ca8"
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
