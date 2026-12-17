class Macinfer < Formula
  desc "Inference engine for mixture-of-experts language models on Apple silicon"
  homepage "https://macinfer.github.io/macinfer/"
  url "https://github.com/macinfer/macinfer/releases/download/v0.10.1/macinfer-0.10.1-arm64-macos.tar.gz"
  sha256 "e4925153053f6e0ca5af25d6d2bcc03d1b963d9a82ba63e67812ef1c9ea6cf94"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bin/macinfer"
    bin.install "bin/macinfer-repack"
    (share/"macinfer").install "share/macinfer/engine.metallib"
    doc.install "share/doc/macinfer/LICENSE"
    doc.install "share/doc/macinfer/THIRD_PARTY_NOTICES.md"
    (doc/"licenses").install Dir["share/doc/macinfer/licenses/*"]
  end

  test do
    output = shell_output("#{bin}/macinfer --help 2>&1")
    assert_match "MacInfer #{version}", output
    assert_path_exists share/"macinfer/engine.metallib"
  end
end
