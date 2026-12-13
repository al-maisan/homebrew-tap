class NodeTracker < Formula
  desc "Telegram alerts when a Bitcoin node falls behind the chain tip"
  homepage "https://github.com/al-maisan/node-tracker"
  version "1.8.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.8.0/node-tracker_1.8.0_darwin_arm64.tar.gz"
      sha256 "959235c251613045338f3ce8bb1d97dce23a75582e87359ac5feacd79391ac54"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.8.0/node-tracker_1.8.0_darwin_amd64.tar.gz"
      sha256 "6b409bb5bd09eb7f5c075bc07416d949cd72577c5890da324f257a98d11c5041"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.8.0/node-tracker_1.8.0_linux_arm64.tar.gz"
      sha256 "51bfb92f73604048f8a0503942802e0f051f6668c1cbbde95eb103751db27063"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.8.0/node-tracker_1.8.0_linux_amd64.tar.gz"
      sha256 "ff057789030f8886fbaa874ca996bb730d72ae80639a7255a9ba5dbe3dfe0bc4"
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
