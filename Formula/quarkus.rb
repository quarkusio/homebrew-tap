# Generated with JReleaser 1.27.0 at 2026-12-09T21:06:59.341759494Z

class Quarkus < Formula
  desc "CLI for Quarkus"
  homepage "https://quarkus.io"
  url "https://github.com/quarkusio/quarkus/releases/download/4.0.2/quarkus-cli-4.0.2.zip"
  version "4.0.2"
  sha256 "b63ede2ce352863ddb24c45f563e28557f4670e560cc435af71c46985b6de497"
  license "Apache-2.0"


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/quarkus" => "quarkus"
  end

  test do
    output = shell_output("#{bin}/quarkus --version")
    assert_match "4.0.2", output
  end
end
