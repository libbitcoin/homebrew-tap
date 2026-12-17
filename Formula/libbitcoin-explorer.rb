class LibbitcoinExplorer < Formula
  desc "Bitcoin Command Line Tool"
  homepage "https://github.com/libbitcoin/libbitcoin-explorer"
  version "4.0.2995"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/libbitcoin/libbitcoin-explorer/releases/download/v4.0.2995/bx-macos-arm64"
      sha256 "792ddd42dccce75d39c0e9eacb0c968627d929b49ab940badf405b404b41b377"
    end
    on_intel do
      url "https://github.com/libbitcoin/libbitcoin-explorer/releases/download/v4.0.2995/bx-macos-x64"
      sha256 "0bb08a0a23bbbe7866007e007a1b02bca68b6b23f03215a78f6fd61034fe47cd"
    end
  end

  def install
    bin.install Dir["bx-macos-*"].first => "bx"
  end

  test do
    system bin/"bx", "version"
  end
end
