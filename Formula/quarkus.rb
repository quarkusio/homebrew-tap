# Generated with JReleaser 1.27.0 at 2026-12-16T10:07:01.777364318Z

class Quarkus < Formula
  desc "CLI for Quarkus"
  homepage "https://quarkus.io"
  url "https://github.com/quarkusio/quarkus/releases/download/4.0.2.1/quarkus-cli-4.0.2.1.zip"
  version "4.0.2.1"
  sha256 "0ec9d58a509ffb393a5a366adb611f301a387598f2e564fb9ccbc262aff2d000"
  license "Apache-2.0"


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/quarkus" => "quarkus"
  end

  test do
    output = shell_output("#{bin}/quarkus --version")
    assert_match "4.0.2.1", output
  end
end
