class LibbitcoinServer < Formula
  desc "Bitcoin Full Node and Query Server"
  homepage "https://github.com/libbitcoin/libbitcoin-server"
  version "4.0.4587"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/libbitcoin/libbitcoin-server/releases/download/v4.0.4587/bs-macos-arm64-sha3"
      sha256 "d9d2a4ce32b3ca39405e5795aeac9698c278f1facf23dbc5ceb787e87d5d3546"
    end
    on_intel do
      url "https://github.com/libbitcoin/libbitcoin-server/releases/download/v4.0.4587/bs-macos-x64-avx2"
      sha256 "f387c70d85813eaa8a5b91bbc8c9638836dfc17384fc66ce946349a10530a9f0"
    end
  end

  def install
    bin.install Dir["bs-macos-*"].first => "bs"
  end

  test do
    system bin/"bs", "--version"
  end
end
