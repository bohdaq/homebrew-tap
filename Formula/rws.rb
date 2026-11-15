class Rws < Formula
  desc "HTTP/1.1, HTTP/2 and HTTP/3 web server, reverse proxy and app framework"
  homepage "https://rws8.tech"
  version "18.37.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.37.0/rws-18.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "eafd74b9970cf4b15ec1c49619f46b1a78563fbb2f22811a8fb226757d150bcb"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.37.0/rws-18.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "75a8e6242436413510aee7f259f7ac45395473d1254456db11e73d46c860235a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.37.0/rws-18.37.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4cbca52c3141e4866cdc74a315bd6dc29ba4df6815db456db667010d2d2391bb"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.37.0/rws-18.37.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2576e963667a08d74f4f9ac60f256eff127d5f18b0100806be24e4cf5ea3ed94"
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
