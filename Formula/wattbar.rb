class Wattbar < Formula
  desc "Solar, grid and battery power from devices on your network, in the menu bar"
  homepage "https://github.com/crispclean/wattbar"
  url "https://github.com/crispclean/wattbar/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "cb8fb3803f5bb17a216cbcff7ca7628a4ff3d8a6b9e6cb3643a5be047460d305"
  license "MIT"
  head "https://github.com/crispclean/wattbar.git", branch: "main"

  depends_on xcode: ["15.0", :build]
  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "wattbar"
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "WattBarApp"
    bin.install ".build/release/wattbar"
    system "scripts/bundle-app.sh", ".build/release/WattBarApp", prefix/"WattBar.app"
  end

  def caveats
    <<~EOS
      To put the menu bar app in your Applications folder and open it:
        ln -sfn #{opt_prefix}/WattBar.app ~/Applications/WattBar.app
        open ~/Applications/WattBar.app

      After `brew upgrade wattbar`, quit WattBar and open it again.
      The background logger (Start recording in the app, or `wattbar service install`)
      keeps running across upgrades.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wattbar version")
  end
end
