class Rws < Formula
  desc "HTTP/1.1, HTTP/2 and HTTP/3 web server, reverse proxy and app framework"
  homepage "https://rws8.tech"
  version "18.38.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.38.0/rws-18.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "48643196251a8a784c6024185e5c7f0876f28f6d7a13549441080906a5f8d986"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.38.0/rws-18.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "05bdd1e3f84b81331e054542e2a5522b06818f553df8f4bc87ddb49cf7541c82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.38.0/rws-18.38.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4ed6b477f6b14fd25f73fceb75580b7e7dab7c60b8809dc4f93a283e1bf109da"
    end
    on_intel do
      url "https://github.com/bohdaq/rust-web-server/releases/download/18.38.0/rws-18.38.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a04ae1d10f850a25b7236eae940e161a4b967b1964ab2366ab308d0ee175e96d"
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
