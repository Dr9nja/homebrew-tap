class Ceng < Formula
  desc "Ceng CLI"
  homepage "https://github.com/Dr9nja/cypher-engine"
  version "0.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Dr9nja/cypher-engine/releases/download/v0.3.0-stable/ceng-macos-arm64"
      sha256 "37b0f670795798cb6722ae82fda603caf6a123279756667c311bff02cb7004b9"
    else
      url "https://github.com/Dr9nja/cypher-engine/releases/download/v0.3.0-stable/ceng-macos-amd64"
      sha256 "732aba8f305e9c539f4f7668bf58fcbc4331d1edd014f97d3d461e905f98e559"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Dr9nja/cypher-engine/releases/download/v0.3.0-stable/ceng-linux-arm64"
      sha256 "bb75e0f037a113ebd5f2efe4b8f6a5ab5580e1a3ac227e09b421525c4d981ddf"
    else
      url "https://github.com/Dr9nja/cypher-engine/releases/download/v0.3.0-stable/ceng-linux-amd64"
      sha256 "ceba853d3ceaf6cc9440f99aba165415872872b5db013001dd6c01c878ea4f18"
    end
  end

  def install
    bin.install Dir["ceng-*"].reject { |f| f.end_with?(".sha256") }.first => "ceng"
  end

  test do
    system "#{bin}/ceng", "-v"
  end
end
