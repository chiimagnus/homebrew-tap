class Roamer < Formula
  desc "CLI automation for Apple Vision Pro Simulator"
  homepage "https://github.com/chiimagnus/Roamer"
  url "https://github.com/chiimagnus/Roamer/releases/download/v0.4.0/roamer-macos-arm64.tar.gz"
  sha256 "0e7673cd7f47524dadaccb04f6f34b1b7e281d65f664f567509e484754477c92"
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
