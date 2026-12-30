class MeetnoteCommunity < Formula
  desc "Local meeting notes with Chinese transcription and optional Feishu integration"
  homepage "https://github.com/decren/MeetNoteCommunity"
  url "https://github.com/decren/MeetNoteCommunity.git",
      revision: "afc6f0a251f91e43005b25f711c8b9c23a2945d8"
  version "0.7.2"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "node@22" => :build
  depends_on "rust" => :build
  depends_on xcode: :build
  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    odie "macOS 14.2 or newer required" if MacOS.version < "14.2"
    ENV.prepend_path "PATH", Formula["node@22"].opt_bin
    ENV["MN_HEADLESS"] = "1"
    ENV["CMAKE_POLICY_VERSION_MINIMUM"] = "3.5"
    ENV["NEXT_TELEMETRY_DISABLED"] = "1"
    ENV["MACOSX_DEPLOYMENT_TARGET"] = "14.2"
    ENV["CARGO_HOME"] = buildpath/".cargo-home"
    system "npm", "install", "--prefix", buildpath/"tools", "--ignore-scripts", "pnpm@9.15.9"
    ENV.prepend_path "PATH", buildpath/"tools/node_modules/.bin"
    system "/bin/bash", "scripts/mac-source.sh"
    prefix.install "target/release/bundle/macos/MeetNote Community.app"
    (bin/"meetnote-community").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_prefix}/MeetNote Community.app" "$@"
    SH
  end

  test do
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", prefix/"MeetNote Community.app"
    assert_match "ffmpeg version", shell_output("\"#{prefix}/MeetNote Community.app/Contents/MacOS/ffmpeg\" -version")
  end
end
