class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  url "https://github.com/schematron-rust/schematron-rust/archive/refs/tags/v0.22.0.tar.gz"
  sha256 "3cf7cf20cc5b8cbee8bb29b33068df2256266161adacd9d1cbb190decd46525d"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]
  head "https://github.com/schematron-rust/schematron-rust.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "schematron-cli")
  end

  test do
    (testpath/"rules.sch").write <<~XML
      <schema xmlns="http://purl.oclc.org/dsdl/schematron">
        <pattern>
          <rule context="order">
            <assert test="total &gt; 0">The total must be positive.</assert>
          </rule>
        </pattern>
      </schema>
    XML
    system bin/"schematron", "fake", "-s", "rules.sch", "-o", "order.xml"
    system bin/"schematron", "-s", "rules.sch", "order.xml"
  end
end
