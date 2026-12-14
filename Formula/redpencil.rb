# Homebrew formula for redpencil, rendered by packaging/homebrew/render.sh at
# each release and pushed to zupolgec/homebrew-tap as Formula/redpencil.rb.
# The @@...@@ placeholders are filled in from the release's SHA256SUMS.
class Redpencil < Formula
  desc "Helper for the redpencil Chrome extension: sends page comments to your coding agent"
  homepage "https://github.com/zupolgec/redpencil"
  version "0.3.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zupolgec/redpencil/releases/download/v0.3.15/redpencil_darwin_arm64.tar.gz"
      sha256 "6d965a2eafe7b58c093c4592d822c68a421c8bd460c2c4d098c0f0bc3b094c7e"
    end
    on_intel do
      url "https://github.com/zupolgec/redpencil/releases/download/v0.3.15/redpencil_darwin_amd64.tar.gz"
      sha256 "d4e31215ae1ae7f9cf0c3eeeddc22e197a5a3a832b643935ef9a3ee86235f8f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zupolgec/redpencil/releases/download/v0.3.15/redpencil_linux_arm64.tar.gz"
      sha256 "646c385c8d9bbf8ff6f798c7c576e593c45d49fe2af5e26ff974ac13071a7966"
    end
    on_intel do
      url "https://github.com/zupolgec/redpencil/releases/download/v0.3.15/redpencil_linux_amd64.tar.gz"
      sha256 "1b9487585122bd2690e896e3f652d306eb721744b1c244875a786c6726c711b4"
    end
  end

  def install
    bin.install "redpencil"
  end

  def caveats
    <<~EOS
      Connect redpencil to your browsers (Chrome, Edge, Brave, Chromium, Vivaldi):
        redpencil install
      Run it again after installing a new browser. To disconnect: redpencil uninstall
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/redpencil --version").strip
  end
end
