class Macinfer < Formula
  desc "Inference engine for mixture-of-experts language models on Apple silicon"
  homepage "https://macinfer.github.io/macinfer/"
  url "https://github.com/macinfer/macinfer/releases/download/v0.8.0/macinfer-0.8.0-arm64-macos.tar.gz"
  sha256 "1969e8022cf4b5f8c881f7cf0776aceccd55fd20865bf45641a4bb56c57f3163"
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
