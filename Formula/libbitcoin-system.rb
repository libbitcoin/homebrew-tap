class LibbitcoinSystem < Formula
  desc "Libbitcoin Release Selector"
  homepage "https://github.com/libbitcoin/libbitcoin-system"
  version "4.0.10784"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/libbitcoin/libbitcoin-system/releases/download/v4.0.10784/selector-macos-arm64"
      sha256 "cc72e31adb783d534e8af8b0c3a2bdb29d88c9f996c43509f3b5799c8cf808de"
    end
    on_intel do
      url "https://github.com/libbitcoin/libbitcoin-system/releases/download/v4.0.10784/selector-macos-x64"
      sha256 "235f8bbb16ce8fea75685335ae786900c59f8d3a9096cfb0a00a096b20f25784"
    end
  end

  def install
    bin.install Dir["selector-macos-*"].first => "selector"
  end

  test do
    system bin/"selector", "--tags"
  end
end
