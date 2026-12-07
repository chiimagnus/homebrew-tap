class Applemapscli < Formula
  desc "Native Apple Maps CLI with ordered multi-stop routes"
  homepage "https://github.com/chiimagnus/AppleMapsCLI"
  url "https://github.com/chiimagnus/AppleMapsCLI/releases/download/v0.1.1/applemaps-macos-arm64.tar.gz"
  sha256 "0407c0f8330c291928320b0ba597a54d842a025ddc95488e261162eaa7bdbfdf"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    odie "AppleMapsCLI requires macOS 15.6 or later" if MacOS.full_version < MacOSVersion.new("15.6")
    bin.install "applemaps"
  end

  test do
    assert_match "USAGE: applemaps", shell_output("#{bin}/applemaps --help")
    assert_match '"via"', shell_output("#{bin}/applemaps directions --json-schema")
  end
end
