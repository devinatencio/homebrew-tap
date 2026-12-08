class Portdx < Formula
  desc "Port and connection diagnostics for TCP/UDP listeners"
  homepage "https://github.com/devinatencio/portdx"
  url "https://github.com/devinatencio/portdx/archive/refs/tags/v0.9.27.tar.gz"
  sha256 "f4dfa18dd2b2d5441c3ca37bfbcdb732f2bdb9269a911180e79082e91339d57a"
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
