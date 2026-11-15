class Rws < Formula
  desc "HTTP/1.1, HTTP/2 and HTTP/3 web server, reverse proxy and app framework"
  homepage "https://rws8.tech"
  version "18.36.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.36.2/rws-18.36.2-aarch64-apple-darwin.tar.gz"
      sha256 "71c8268380d8b4cf1aadd920dcf0ba7cc017659e1ac23e4c008270b4968b2fb3"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.36.2/rws-18.36.2-x86_64-apple-darwin.tar.gz"
      sha256 "a9bde215ce99069302e8553dacea91b8a1004826e94cf650548e84000f189ff9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.36.2/rws-18.36.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3ec17a424dd21b3f15024a9a054a1245632b6ce0ec0cf5ec4867d774196c4d34"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.36.2/rws-18.36.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9bf9dbd0aac30384c10b6df595dcfee54cbb46472d559bd830f8de41b43983fa"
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
