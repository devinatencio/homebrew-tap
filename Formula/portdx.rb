class Portdx < Formula
  desc "Port and connection diagnostics for TCP/UDP listeners"
  homepage "https://github.com/devinatencio/portdx"
  url "https://github.com/devinatencio/portdx/archive/refs/tags/v0.9.26.tar.gz"
  sha256 "3126f1614afba05c8a45fae5d047052f3d64e6aab9818b74421f17b3c5876a29"
  license "MIT"
  head "https://github.com/devinatencio/portdx.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/portdx"

    man1.install "docs/portdx.1"
    doc.install "README.md"
    bin.install "scripts/download-geoip.sh" => "portdx-download-geoip"
  end

  def caveats
    <<~EOS
      Optional GeoIP data can be downloaded with:
        portdx-download-geoip
      or, to skip the large city database:
        portdx-download-geoip --no-city
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portdx --version")
    assert_match "find and free", shell_output("#{bin}/portdx --help")
    assert_predicate bin/"portdx-download-geoip", :exist?
  end
end
