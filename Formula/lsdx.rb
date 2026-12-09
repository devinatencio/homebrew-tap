class Lsdx < Formula
  desc "Fast, colorful ls alternative with Git and disk-usage views"
  homepage "https://github.com/devinatencio/lsdx"
  url "https://github.com/devinatencio/lsdx/archive/refs/tags/v1.4.1.tar.gz"
  sha256 "117123db77745526c8761b7ad003d9dfa991807dc0e127f52571d0553371dd75"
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
