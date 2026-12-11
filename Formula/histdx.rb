class Histdx < Formula
  desc "Time machine for your shell history"
  homepage "https://github.com/devinatencio/histdx"
  url "https://github.com/devinatencio/histdx/releases/download/v0.22.0/histdx-0.22.0.tar"
  sha256 "827423485898c2d510dcbecb62ad24089f8ea6c07f2615c08177c93bda4496d9"
  license "MIT"
  head "https://github.com/devinatencio/histdx.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "."

    man1.install "docs/histdx.1"
    doc.install "README.md"
    (doc/"docs").install Dir["docs/*.md"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/histdx version")
    assert_match "time machine", shell_output("#{bin}/histdx --help")
    assert_match "usage: histdx guide", shell_output("#{bin}/histdx guide --help")
  end
end
