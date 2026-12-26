class NodeTracker < Formula
  desc "Telegram alerts when a Bitcoin node falls behind the chain tip"
  homepage "https://github.com/al-maisan/node-tracker"
  version "1.8.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.8.1/node-tracker_1.8.1_darwin_arm64.tar.gz"
      sha256 "7200189d3d35819001c76d9a51303c38dbaa43db111e8a4499ee3122cea8e542"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.8.1/node-tracker_1.8.1_darwin_amd64.tar.gz"
      sha256 "0c6e331928a6197085b89224ae0b2328db6055a1b0ce1f55016798977a310857"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.8.1/node-tracker_1.8.1_linux_arm64.tar.gz"
      sha256 "0edc545c7de4464910b296406575655e11cdab06c4e204ffed58df510dc241c4"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.8.1/node-tracker_1.8.1_linux_amd64.tar.gz"
      sha256 "be8405ab6f7f8a71403f7b5ef568f1acbcc00cef7a2773cbc40f578d2370d5b1"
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
