class MissionColors < Formula
  desc "Color-code window previews and add app icons in macOS Mission Control"
  homepage "https://github.com/IsItGreg/mission-colors"
  url "https://github.com/IsItGreg/mission-colors/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "09795ef8b36eb37ef41b4ff81b6fe97d191e4c1bd9ac708a0e9b675a4ee2235b"
  license "MIT"

  bottle do
    root_url "https://github.com/IsItGreg/homebrew-tap/releases/download/v1.0.0"
    sha256 cellar: :any_skip_relocation, all: "436195a23a603cb73f0d67e020cdd5514875877b089209a002849ba3968971e0"
  end

  depends_on macos: :sonoma

  def install
    system "./scripts/build.sh"
    libexec.install "build/Mission Colors.app"

    bin.mkpath
    (bin/"mission-colors").write <<~SH
      #!/bin/sh
      set -eu
      launcher="$(/bin/realpath "$0")"
      app="$(/usr/bin/dirname "$launcher")/../libexec/Mission Colors.app"
      case "${1:-}" in
        --version) exec /usr/bin/plutil -extract CFBundleShortVersionString raw "$app/Contents/Info.plist" ;;
        --reveal) exec /usr/bin/open -R "$app" ;;
        "") exec /usr/bin/open "$app" ;;
        *) echo "Usage: mission-colors [--version | --reveal]" >&2; exit 1 ;;
      esac
    SH
    (bin/"mission-colors").chmod 0755
  end

  def caveats
    <<~EOS
      Run mission-colors to open the app. Click the overlapping rectangles in
      the menu bar to change your settings. To find the app in Finder, run
      mission-colors --reveal.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mission-colors --version").strip
    assert_path_exists libexec/"Mission Colors.app/Contents/MacOS/MissionColors"
    system "/usr/bin/codesign", "--verify", "--strict", "--all-architectures", libexec/"Mission Colors.app"
  end
end
