class Rws < Formula
  desc "HTTP/1.1, HTTP/2 and HTTP/3 web server, reverse proxy and app framework"
  homepage "https://rws8.tech"
  version "18.40.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.40.0/rws-18.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "be906ba1fa3f1bb7d20c257e259547a9a67a222c4bcd20042fa0c44c465987fe"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.40.0/rws-18.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "4b38dc591669db63c24f7defac5bd014a68669dd69a1d8c89e16335b0146bd7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.40.0/rws-18.40.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bf5d4139cb5e0db581e3fe7af5d9030a352b501edb624c6f531b6bd9b660ed27"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.40.0/rws-18.40.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9eb44d14760c76812f8612a2ed98710321dfff041fb0d683f627ac8e81d473c6"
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
