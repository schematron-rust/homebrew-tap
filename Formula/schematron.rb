class Schematron < Formula
  desc "Validate XML against Schematron schemas and generate fake documents"
  homepage "https://schematron-rust.github.io"
  version "0.27.0"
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
    root_url "https://github.com/schematron-rust/homebrew-tap/releases/download/schematron-0.27.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "7d9da601b1379a5127ad6d2db4a7d9868c1c9cc387b4fd79cf84f1980dd9542b"
    sha256 cellar: :any_skip_relocation, big_sur:       "38d9a8a842036fd2688a5196582bedfc5e4f8490ec7fcba5cabfd016736a723b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "cb3d81582a2f3da0bb3590594c2d14f3fcaf475ada206a6f5468e81b4cb62573"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "369ccb21755b7b397526ae940ee3a2093aa8b3d65805273dc1c0687224004617"
  end

  on_macos do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.27.0/schematron-0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "31b53ed7306b85d26d0febe3ec56da21e63bb43e1a6701ba4b7a3538c63fdacc"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.27.0/schematron-0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "39554ef1bdce5ac6657f2b3d94c8017570dab6c24c8780d997b3abc258a738dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.27.0/schematron-0.27.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1fc9106587186ebeda9a95645f3ab5844964a226f3d93ae5d36c7e2935c5e8dc"
    end
    on_intel do
      url "https://github.com/schematron-rust/schematron-rust/releases/download/v0.27.0/schematron-0.27.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "abe83ae15ac22d154d25b8c6f8364afa4b8e8b151b6a166a90d738575f63a69e"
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
