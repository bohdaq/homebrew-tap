class Rws < Formula
  desc "HTTP/1.1, HTTP/2 and HTTP/3 web server, reverse proxy and app framework"
  homepage "https://rws8.tech"
  version "18.36.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.36.1/rws-18.36.1-aarch64-apple-darwin.tar.gz"
      sha256 "ac2192f028b501022fbf1ace9dfc7d4edee0d288a50db2b9d357826b5cde945e"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.36.1/rws-18.36.1-x86_64-apple-darwin.tar.gz"
      sha256 "79ecec84d032fc0a775142a2a5b5a045cdc88f79ff53d2a85182a9ff55132f67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.36.1/rws-18.36.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5be9b8734d4664397bc6626f83766f6928c10f459dd4b5431470970154efc3a6"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.36.1/rws-18.36.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7765a7968640c82b6d20bd8e17dbfe04220d1adb754e5cb532ddcf9e9422d359"
    end
  end

  def install
    bin.install "rws"
  end

  test do
    port = free_port
    pid = spawn bin/"rws", "--port=#{port}"
    sleep 2
    assert_match "OK", shell_output("curl -s http://127.0.0.1:#{port}/healthz")
  ensure
    Process.kill("TERM", pid)
  end
end
