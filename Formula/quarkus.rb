# Generated with JReleaser 1.3.0 at 2026-12-02T08:53:54.029013329Z
class Quarkus < Formula
  desc "CLI for Quarkus"
  homepage "https://quarkus.io"
  url "https://github.com/quarkusio/quarkus/releases/download/3.40.2/quarkus-cli-3.40.2.zip"
  version "3.40.2"
  sha256 "e4b862bb75d4a43bde15cc716f8a50838275ecc9908cf23d2fd916130d230817"
  license "Apache-2.0"


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/quarkus" => "quarkus"
  end

  test do
    output = shell_output("#{bin}/quarkus --version")
    assert_match "3.40.2", output
  end
end
