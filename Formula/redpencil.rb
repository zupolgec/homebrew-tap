# Homebrew formula for redpencil, rendered by packaging/homebrew/render.sh at
# each release and pushed to zupolgec/homebrew-tap as Formula/redpencil.rb.
# The @@...@@ placeholders are filled in from the release's SHA256SUMS.
class Redpencil < Formula
  desc "Helper for the redpencil Chrome extension: sends page comments to your coding agent"
  homepage "https://github.com/zupolgec/redpencil"
  version "0.3.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zupolgec/redpencil/releases/download/v0.3.14/redpencil_darwin_arm64.tar.gz"
      sha256 "f5278115af277a1c8ea39065ce5e507ee37c1bb9262a814d564ddb987f9a8756"
    end
    on_intel do
      url "https://github.com/zupolgec/redpencil/releases/download/v0.3.14/redpencil_darwin_amd64.tar.gz"
      sha256 "4e9c4741888fb94a8bc80d843a7ef60d4613c2ce624773abdabc20ab441e9da9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zupolgec/redpencil/releases/download/v0.3.14/redpencil_linux_arm64.tar.gz"
      sha256 "3c22cacedad6115a3c99a03f0747e046a85cc4185ac181f6a4f87efa62943e9b"
    end
    on_intel do
      url "https://github.com/zupolgec/redpencil/releases/download/v0.3.14/redpencil_linux_amd64.tar.gz"
      sha256 "6888726a462dd49e7c1919912535975c6aed5d1d9cd1ddeb16d193d0540e5717"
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
