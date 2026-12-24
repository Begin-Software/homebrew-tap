class Plop < Formula
  desc "Put a file on the web. File hosting for AI coding agents."
  homepage "https://plop.so"
  version "0.1.20261224172726"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261224172726/plop-darwin-arm64"
      sha256 "2cfa73fc156ea0f0ad6b1c6f1545c198461d6282d1697891912fd9b75fa8bca8"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261224172726/plop-darwin-x64"
      sha256 "9989d3bcc0a8209256a14dbaaeabdd7afd830d7c5ce60591c21f811801e528b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261224172726/plop-linux-arm64"
      sha256 "e6eb455180d36df099a416ab036e28c0658f9990304947b553401554356659cf"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261224172726/plop-linux-x64"
      sha256 "f7ed4ba48109fef924e9ac4de51327e3d5da1899b943bd3e47e4dba31b45b8f1"
    end
  end

  def install
    bin.install stable.url.split("/").last => "plop"
  end

  test do
    assert_match "plop", shell_output("#{bin}/plop version")
  end
end
