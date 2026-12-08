class Portdx < Formula
  desc "Port and connection diagnostics for TCP/UDP listeners"
  homepage "https://github.com/devinatencio/portdx"
  url "https://github.com/devinatencio/portdx/archive/refs/tags/v0.9.22.tar.gz"
  sha256 "13f5c9ed55ad0c8ca0d9e231bd672caf932950943d51293dd38d4b943e11fa54"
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
