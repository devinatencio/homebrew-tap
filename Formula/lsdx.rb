class Lsdx < Formula
  desc "Fast, colorful ls alternative with Git and disk-usage views"
  homepage "https://github.com/devinatencio/lsdx"
  url "https://github.com/devinatencio/lsdx/archive/refs/tags/v1.3.1.tar.gz"
  sha256 "c3b6605e05744442efcb8690782d7c9bbb0bf8a667076685c104c00a07845766"
  license "MIT"
  head "https://github.com/devinatencio/lsdx.git", branch: "main"

  depends_on "go" => :build
  depends_on "ripgrep"

  def install
    ldflags = "-X github.com/devinatencio/lsdx/internal/version.Version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/lsdx"

    man1.install "man/lsdx.1"
    generate_completions_from_executable(bin/"lsdx", "completion")
    doc.install "README.md", "docs/CLI_REFERENCE.md",
                "docs/CONFIGURATION.md", "docs/THEMES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lsdx --version")

    (testpath/"hello.txt").write "hi\n"
    assert_match "hello.txt", shell_output("#{bin}/lsdx --color=never #{testpath}")

    (testpath/"code.go").write "package main\n"
    assert_match "code.go:1:package main", shell_output("#{bin}/lsdx grep package #{testpath}")
  end
end
