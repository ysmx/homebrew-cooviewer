cask "cooviewer" do
  version "1.7.3"
  sha256 "0fb1f4c34c3943b80dd0710418365813e6ada181e558f98cda5ce7bf804f9ebb"

  url "https://github.com/ysmx/cooViewer/releases/download/v#{version}/cooViewer.zip"
  name "cooViewer"
  desc "macOS image viewer for comics/manga. macOS 10.14+ Universal binary. Supports ZIP, RAR, CBZ, CBR, 7Z, PDF, etc."
  homepage "https://github.com/ysmx/cooViewer"

  depends_on macos: :mojave

  app "cooViewer.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/cooViewer.app"]
  end
end
