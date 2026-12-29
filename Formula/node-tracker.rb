class NodeTracker < Formula
  desc "Telegram alerts when a Bitcoin node falls behind the chain tip"
  homepage "https://github.com/al-maisan/node-tracker"
  version "1.9.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.9.1/node-tracker_1.9.1_darwin_arm64.tar.gz"
      sha256 "38a284cd9983a3d8fc879c26f3ec12ed424eb1ab3ee1c9fe5fb1aeeb8985c5ad"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.9.1/node-tracker_1.9.1_darwin_amd64.tar.gz"
      sha256 "d44b9990b9aa29ae8320f96e9f70de879904e929a03e7eac1d861100fd711b4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.9.1/node-tracker_1.9.1_linux_arm64.tar.gz"
      sha256 "c6540cbc75bfe43c4e3258fd9d73e067d6744e33914f8af7ddda00eaf47abce1"
    end
    on_intel do
      url "https://github.com/al-maisan/node-tracker/releases/download/v1.9.1/node-tracker_1.9.1_linux_amd64.tar.gz"
      sha256 "4fec871b9c97d7394b70f2b50e26ab65530dff9b528392d4cb98553941adebf6"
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
