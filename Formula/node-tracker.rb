class NodeTracker < Formula
  desc "Telegram alerts when a Bitcoin node falls behind the chain tip"
  homepage "https://github.com/al-maisan/node-tracker"
  version "1.9.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.9.0/node-tracker_1.9.0_darwin_arm64.tar.gz"
      sha256 "e5933eb1707d7498b8c46e493d10b287c34eb55c4c6887ecb7a99dc7edaee227"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.9.0/node-tracker_1.9.0_darwin_amd64.tar.gz"
      sha256 "5efd2ac3e2ea492b8e5328dbda31a06ac60bd244b122631b7638783df6adc8e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.9.0/node-tracker_1.9.0_linux_arm64.tar.gz"
      sha256 "16424bfe4524361c88c3a2183f9d51dd1d94ef9ff7a0e522de8654d9573d6fe7"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.9.0/node-tracker_1.9.0_linux_amd64.tar.gz"
      sha256 "6fea98d23180576ffeac33fdf2ab4c0c27cfa86ed63d31ebde5349e8c6a14aaf"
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
