class Plop < Formula
  desc "Put a file on the web. File hosting for AI coding agents."
  homepage "https://plop.so"
  version "0.1.20261223213807"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223213807/plop-darwin-arm64"
      sha256 "083dbd83553ae36576144706bc5ae790933de208704a3a20393118adba9f20ed"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223213807/plop-darwin-x64"
      sha256 "50184a6743d7fe738f6fcdb86f6cc24edd80eb5bc413c4b03c5b3eaad58af9d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223213807/plop-linux-arm64"
      sha256 "b1c0c1510b99f14937e4cec9b4c66444ad3e03f14fbcaa80408500708b59566e"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223213807/plop-linux-x64"
      sha256 "0425f05c4b11c9ff2c75b66335fc5166a7c523e6784dfc5549853eb1b2f6a5c4"
    end
  end

  def install
    bin.install stable.url.split("/").last => "plop"
  end

  test do
    assert_match "plop", shell_output("#{bin}/plop version")
  end
end
