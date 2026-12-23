class Plop < Formula
  desc "Put a file on the web. File hosting for AI coding agents."
  homepage "https://plop.so"
  version "0.1.20261223211728"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223211728/plop-darwin-arm64"
      sha256 "0b150ccc779419918eefe06a80fbfa04cbf45855211cf174d135524eb2ac573e"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223211728/plop-darwin-x64"
      sha256 "aaffb9ef6630750a3a6d0817d3fa233cfbab15a4b6fa33d465984c9bce9610f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223211728/plop-linux-arm64"
      sha256 "43e69ab99e570538039974356fee1a9f52ed487f359d317566e0afe1fa3bcda0"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223211728/plop-linux-x64"
      sha256 "77e1f67cab39dfa905312fc8e4a1fb67c7ed3616928bd6b6b9f4079ac0c88a2e"
    end
  end

  def install
    bin.install stable.url.split("/").last => "plop"
  end

  test do
    assert_match "plop", shell_output("#{bin}/plop version")
  end
end
