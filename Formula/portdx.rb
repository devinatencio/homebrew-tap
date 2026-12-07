class Portdx < Formula
  desc "Port and connection diagnostics for TCP/UDP listeners"
  homepage "https://github.com/devinatencio/portdx"
  url "https://github.com/devinatencio/portdx/archive/refs/tags/v0.9.13.tar.gz"
  sha256 "8db3e8703b1e7ae2e85d613c0aeeb6067962c383f9a456f36e7dd5aae8dd4dff"
  license "MIT"
  head "https://github.com/devinatencio/portdx.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/portdx"

    man1.install "docs/portdx.1"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portdx --version")
    assert_match "find and free", shell_output("#{bin}/portdx --help")
  end
end
