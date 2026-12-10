class Portdx < Formula
  desc "Port and connection diagnostics for TCP/UDP listeners"
  homepage "https://github.com/devinatencio/portdx"
  url "https://github.com/devinatencio/portdx/archive/refs/tags/v0.9.29.tar.gz"
  sha256 "0423b477f4c561a4d7b4420b5aae0a2f9c8d5b35916bb951654afd9612e5eaf6"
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
    (pkgshare/"lig").install "completions/portdx.toml"
  end

  def caveats
    <<~EOS
      Optional GeoIP data can be downloaded with:
        portdx-download-geoip
      or, to skip the large city database:
        portdx-download-geoip --no-city

      Lig/Fig autocomplete spec:
        #{opt_pkgshare}/lig/portdx.toml
      Copy it into the folder printed by `lig specs path`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portdx --version")
    assert_match "find and free", shell_output("#{bin}/portdx --help")
    assert_predicate bin/"portdx-download-geoip", :exist?
    assert_predicate pkgshare/"lig/portdx.toml", :exist?
  end
end
