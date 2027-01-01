class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.29.1"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  bottle do
    root_url "https://github.com/schematron-rust/homebrew-tap/releases/download/schematron-0.29.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8f1aab6a7442aecc282d9d5fccab842e4132b581fb156fc324373f6208a23d00"
    sha256 cellar: :any_skip_relocation, big_sur:       "205c688dabed5f7fddaf9247487f3b2e2165cad891b1caa6f88460f3a547727e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6bfbe18ef07b4d84bc9d43a75240b5e28c1e8615fc97cde5e0ceda5fbd0c1e15"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7d01772f40c59f221570a0d2b88de063d004be25bcce2923ad1ae348a05284be"
  end

  on_macos do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.29.1/schematron-0.29.1-aarch64-apple-darwin.tar.gz"
      sha256 "74c7f8793f22ee8ce8f33327441799de0877cfec716ef3ce7227003f3f5f5d73"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.29.1/schematron-0.29.1-x86_64-apple-darwin.tar.gz"
      sha256 "e3d00feb547fef834be3b8ee8f8df4fa8589b7c45225ec0cf4cafdd06aa378f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.29.1/schematron-0.29.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e35d67a5a6c7fb4b3b02586aaed6b930b2bb1448388c0ede55edeb95c519b00f"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.29.1/schematron-0.29.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ffc35c04ba8a13d9931aeee8894027ce16a2b444d768b91cc223d0d1c1c64187"
    end
  end

  def install
    bin.install "schematron"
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
