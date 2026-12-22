# Run scripts/update-formula.sh <version> after building the release assets.
# Copy the resulting build/release/aqp-display.rb into the tap.
class AqpDisplay < Formula
  desc "HiDPI scaling and monitor input switching for Apple Silicon Macs"
  homepage "https://github.com/PedValme/aqp-display"
  url "https://github.com/PedValme/aqp-display/releases/download/v0.1.3/aqp-display-cli-arm64.tar.gz"
  version "0.1.3"
  sha256 "e05bef9d9332d67370e31b2e7914fd724c115e0c2aab3cf24d8f992a165aafe9"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  resource "app" do
    url "https://github.com/PedValme/aqp-display/releases/download/v0.1.3/AQP-Display-app-arm64.tar.gz"
    sha256 "a6f0c28c1f2bb4e2d56c75950ada72f0e44ca7cff4e6d24547aa4b8b9f31a9f0"
  end

  def install
    bin.install "aqp-display"
    resource("app").stage do
      # Homebrew stages inside the archive's only top-level directory.
      (prefix/"AQP Display.app").install Pathname.pwd.children
    end
  end

  def caveats
    <<~EOS
      Use the one-command installer to install or update the app:
        curl -fsSL https://raw.githubusercontent.com/PedValme/aqp-display/main/install.sh | bash

      brew upgrade does not update a copy in Applications.
      To copy the app by hand, remove the old copy first and use ditto with a fresh destination:
        ditto "#{opt_prefix}/AQP Display.app" "/Applications/AQP Display.app"
        open -a "/Applications/AQP Display.app"

      If needed, use "$HOME/Applications/AQP Display.app" in both commands.
    EOS
  end

  test do
    system bin/"aqp-display", "--help"
  end
end
