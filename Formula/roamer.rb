class Roamer < Formula
  desc "CLI automation for Apple Vision Pro Simulator"
  homepage "https://github.com/chiimagnus/Roamer"
  url "https://github.com/chiimagnus/Roamer/releases/download/v0.2.0/roamer-macos-arm64.tar.gz"
  sha256 "e691e89604fc4561c277c7d8ea2b8534005491d891c1639a89319265c807fab8"
  license "AGPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :tahoe
  depends_on xcode: "27.0"

  def install
    odie "Roamer requires macOS 26.6 or later" if MacOS.full_version < MacOSVersion.new("26.6")
    bin.install "roamer"
    prefix.install "LICENSE"
  end

  test do
    assert_equal "roamer #{version}", shell_output("#{bin}/roamer --version").strip
  end
end
