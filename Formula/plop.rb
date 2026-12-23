class Plop < Formula
  desc "Put a file on the web. File hosting for AI coding agents."
  homepage "https://plop.so"
  version "0.1.20261223012200"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223012200/plop-darwin-arm64"
      sha256 "7b9689d97673cdc48e4dfd3cef23b7189ba5d6af8e55ff963130bedb5b1f8cec"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223012200/plop-darwin-x64"
      sha256 "d537e61484cba98b7e0d7e7ef6b1b7b7d38ff70dcab1dbf1477486b478210de5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223012200/plop-linux-arm64"
      sha256 "b9ccb472d04bca1f268e7f8cde7f456688dca7ca8ac6edb771821d0842962af0"
    else
      url "https://github.com/Begin-Software/plop-cli/releases/download/v0.1.20261223012200/plop-linux-x64"
      sha256 "bc5ff260a04b69638febaaaaee6d11010d072bbdb22f78ca1a3bae73e26858cd"
    end
  end

  def install
    bin.install stable.url.split("/").last => "plop"
  end

  test do
    assert_match "plop", shell_output("#{bin}/plop version")
  end
end
