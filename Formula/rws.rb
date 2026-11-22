class Rws < Formula
  desc "HTTP/1.1, HTTP/2 and HTTP/3 web server, reverse proxy and app framework"
  homepage "https://rws8.tech"
  version "18.39.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.39.0/rws-18.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "3f69e2f3385d645fc8b866d3afebb19170fb50061a5bc6f08676f994c4048f35"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.39.0/rws-18.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "2453bdc983346e3f96e90f0c0ca3cac44d185cbf3e7f43f8db01e18eb58d65a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.39.0/rws-18.39.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab4b3bf96a4607e1ca85cd0fface63d0ebd819cf6fd73d43c0d912d57585bdf9"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.39.0/rws-18.39.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b6c92cfbae88b956a41dacc63b4f39c41ff8f3c4d6c939eb5cc9c2f392cc4f79"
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
