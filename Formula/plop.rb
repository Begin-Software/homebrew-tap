class Plop < Formula
  desc "Put a file on the web. File hosting for AI coding agents."
  homepage "https://plop.so"
  version "0.1.20261223014402"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223014402/plop-darwin-arm64"
      sha256 "fc9962ffe5e764af5083df70d9ff68c708e199d15cafe04bd4e7af9b288f96ff"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223014402/plop-darwin-x64"
      sha256 "0bc722ea68327875101aa2972fac58669b7b7ae2333728c64a9f66cc662356b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223014402/plop-linux-arm64"
      sha256 "43e69ab99e570538039974356fee1a9f52ed487f359d317566e0afe1fa3bcda0"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223014402/plop-linux-x64"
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
